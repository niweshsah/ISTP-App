import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/biodiversity_bloc.dart';
import '../bloc/biodiversity_event.dart';
import '../bloc/biodiversity_state.dart';

/// Screen for adding a new biodiversity entry
class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Entry'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocConsumer<BiodiversityBloc, BiodiversityState>(
        listener: (context, state) {
          // Handle save success
          if (state.saveStatus == SaveStatus.saved) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Entry saved successfully!'),
                backgroundColor: Colors.green.shade700,
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.of(context).pop();
          }

          // Handle save error
          if (state.saveStatus == SaveStatus.error && state.saveError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.saveError!),
                backgroundColor: Colors.red.shade700,
                behavior: SnackBarBehavior.floating,
              ),
            );
            setState(() => _isSubmitting = false);
          }

          // Handle image capture error
          if (state.imageCaptureStatus == ImageCaptureStatus.error &&
              state.imageCaptureError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.imageCaptureError!),
                backgroundColor: Colors.orange.shade700,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }

          // Handle location error
          if (state.locationStatus == LocationStatus.error &&
              state.locationError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.locationError!),
                backgroundColor: Colors.orange.shade700,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image Section
                  _buildImageSection(context, state),
                  const SizedBox(height: 24),

                  // Location Section
                  _buildLocationSection(context, state),
                  const SizedBox(height: 24),

                  // Species Name Field
                  _buildNameField(context),
                  const SizedBox(height: 32),

                  // Save Button
                  _buildSaveButton(context, state),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, BiodiversityState state) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.camera_alt,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Species Photo',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                if (state.hasImage)
                  IconButton(
                    icon: const Icon(Icons.clear, color: Colors.red),
                    onPressed: () {
                      context.read<BiodiversityBloc>().add(
                        const ClearImageEvent(),
                      );
                    },
                    tooltip: 'Remove image',
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // Image Preview or Placeholder
            if (state.hasImage)
              _buildImagePreview(state.capturedImagePath!)
            else
              _buildImagePlaceholder(context, state),

            const SizedBox(height: 16),

            // Camera/Gallery Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                        state.imageCaptureStatus == ImageCaptureStatus.capturing
                            ? null
                            : () {
                              context.read<BiodiversityBloc>().add(
                                const CaptureImageEvent(),
                              );
                            },
                    icon:
                        state.imageCaptureStatus == ImageCaptureStatus.capturing
                            ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                            : const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                        state.imageCaptureStatus == ImageCaptureStatus.capturing
                            ? null
                            : () {
                              context.read<BiodiversityBloc>().add(
                                const PickImageFromGalleryEvent(),
                              );
                            },
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Gallery'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview(String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.file(
        File(imagePath),
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48, color: Colors.red),
                  SizedBox(height: 8),
                  Text('Failed to load image'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImagePlaceholder(BuildContext context, BiodiversityState state) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      child: Center(
        child:
            state.imageCaptureStatus == ImageCaptureStatus.capturing
                ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Opening camera...'),
                  ],
                )
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 64,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Capture or select a photo',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
      ),
    );
  }

  Widget _buildLocationSection(BuildContext context, BiodiversityState state) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                const Text(
                  'GPS Coordinates',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Location Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color:
                    state.hasLocation
                        ? Colors.green.shade50
                        : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                      state.hasLocation
                          ? Colors.green.shade200
                          : Colors.grey.shade300,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    state.hasLocation
                        ? Icons.check_circle
                        : Icons.location_searching,
                    color: state.hasLocation ? Colors.green : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child:
                        state.locationStatus == LocationStatus.fetching
                            ? const Row(
                              children: [
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text('Fetching location...'),
                              ],
                            )
                            : state.hasLocation
                            ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Latitude: ${state.latitude!.toStringAsFixed(6)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Longitude: ${state.longitude!.toStringAsFixed(6)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            )
                            : Text(
                              'Tap button to get current location',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Get Location Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed:
                    state.locationStatus == LocationStatus.fetching
                        ? null
                        : () {
                          context.read<BiodiversityBloc>().add(
                            const GetCurrentLocationEvent(),
                          );
                        },
                icon:
                    state.locationStatus == LocationStatus.fetching
                        ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                        : Icon(
                          state.hasLocation ? Icons.refresh : Icons.my_location,
                        ),
                label: Text(
                  state.hasLocation
                      ? 'Update Location'
                      : 'Get Current Location',
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNameField(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.eco, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                const Text(
                  'Species Information',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Species Name',
                hintText: 'e.g., Oak Tree, Rose Bush...',
                prefixIcon: const Icon(Icons.nature),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter the species name';
                }
                if (value.trim().length < 2) {
                  return 'Name must be at least 2 characters';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context, BiodiversityState state) {
    final bool canSave = state.hasImage && state.hasLocation && !_isSubmitting;

    return ElevatedButton(
      onPressed: canSave ? () => _saveEntry(context, state) : null,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      child:
          _isSubmitting || state.saveStatus == SaveStatus.saving
              ? const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text('Saving...', style: TextStyle(fontSize: 16)),
                ],
              )
              : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.save),
                  SizedBox(width: 8),
                  Text('Save Entry', style: TextStyle(fontSize: 16)),
                ],
              ),
    );
  }

  void _saveEntry(BuildContext context, BiodiversityState state) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isSubmitting = true);

    context.read<BiodiversityBloc>().add(
      SaveEntryEvent(name: _nameController.text),
    );
  }
}
