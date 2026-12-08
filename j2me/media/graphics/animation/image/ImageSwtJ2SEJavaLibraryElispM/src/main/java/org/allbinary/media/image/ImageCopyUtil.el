;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.image

(defclass ImageCopyUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_openGLFeatureFactory :initform nil)
   (f_openGLUtil :initform nil)
   (f_openGLESImageExclusionUtil :initform nil)
   (f_NO_COPY :initform nil)
   (f_UNABLE :initform nil)
   (f_INFORMATION :initform nil)
   (f_LEADERBOARD :initform nil)))

(defvar ImageCopyUtil.jcell_instance :jnone)
(defun ImageCopyUtil.jstatic_instance ()
  (when (eq ImageCopyUtil.jcell_instance :jnone) (setq ImageCopyUtil.jcell_instance nil) (setq ImageCopyUtil.jcell_instance (ImageCopyUtil.jnew_0)))
  ImageCopyUtil.jcell_instance)
(defun ImageCopyUtil.jset_instance (value) (setq ImageCopyUtil.jcell_instance value))
(gv-define-simple-setter ImageCopyUtil.jstatic_instance ImageCopyUtil.jset_instance)

    
(defun ImageCopyUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCopyUtil.jstatic_instance)))))

    
(defun ImageCopyUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCopyUtil)))
    (ImageCopyUtil.jinit_0 this)
    this))

(defun ImageCopyUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_openGLFeatureFactory) (OpenGLFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_openGLUtil) (OpenGLUtil.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageExclusionUtil) (OpenGLESImageExclusionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
    (setf (slot-value this 'f_UNABLE) "Unable to scale image without dimensions")
    (setf (slot-value this 'f_INFORMATION) "about_")
    (setf (slot-value this 'f_LEADERBOARD) "leaderboard")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImageForRotation_1) (cl-defgeneric jm_createImageForRotation_1 (this p1)))
(cl-defmethod jm_createImageForRotation_1 ((this ImageCopyUtil) l_originalImage)
  (let (l_image)
    (cl-block jreturn
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (setf l_image l_originalImage)
            (setf l_image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.lexicalField this 'f_openGLUtil) l_image))
            (cl-return-from jreturn l_image))
            (progn
            (cl-return-from jreturn (jm_createImage_1 this l_originalImage)))))))

    
(unless (fboundp 'jm_createImage_1) (cl-defgeneric jm_createImage_1 (this p1)))
(cl-defmethod jm_createImage_1 ((this ImageCopyUtil) l_originalImage)
  (let (l_originalImage2 l_openGLESImage l_image l_originalImmutableImage l_originalMutableImage)
    (cl-block jreturn
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_originalImage)))
        (setf l_originalImage2 l_originalImage)
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 l_originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_originalImage))
                (setf l_originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 l_openGLESImage))))))
        (setf l_image nil)
        (if (jm_isMutable_0 l_originalImage2)
            (progn
            (setf l_originalMutableImage l_originalImage2)
            (setf l_image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (jm_getImageData_0 (slot-value l_originalMutableImage 'f_image))))))
            (progn
            (setf l_originalImmutableImage l_originalImage2)
            (setf l_image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (jm_getImageData_0 (slot-value l_originalImmutableImage 'f_image)))))))
        (setf l_image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.lexicalField this 'f_openGLUtil) l_image))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImageWH_4) (cl-defgeneric jm_createImageWH_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createImageWH_4 ((this ImageCopyUtil) l_originalImage l_width l_height l_mutable)
  (let (l_originalImage2 l_openGLESImage l_image l_originalImmutableImage l_imageData2 l_imageData l_originalMutableImage)
    (cl-block jreturn
        (setf l_originalImage2 l_originalImage)
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_originalImage)))
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (if (SwtOpenGLESImageBridge.jm_isCustomScaling_2 (JR.lexicalField this 'f_openGLESImageExclusionUtil) l_originalImage)
                (progn
                (cl-return-from jreturn (jm_createImage2_4 this l_originalImage l_width l_height l_mutable))))
            (if (>= (jm_getType_0 l_originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_originalImage))
                (setf l_originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 l_openGLESImage))))))
        (setf l_image nil)
        (if (and (jm_isMutable_0 l_originalImage2) l_mutable)
            (progn
            (setf l_originalMutableImage l_originalImage2)
            (if (not (null (jm_getImage_0 l_originalMutableImage)))
                (progn
                (setf l_imageData2 (jm_getImageData_0 (slot-value l_originalMutableImage 'f_image)))
                (setf l_imageData (jm_scaledTo_2 l_imageData2 l_width l_height))
                (setf l_image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 l_imageData))))
                (progn
                (setf l_image (SwtMutableImage.jnew_2 (jm_getName_0 l_originalMutableImage) (PostLoadSwtMutableImageProcessor.jnew_1 l_originalMutableImage))))))
            (progn
            (setf l_originalImmutableImage l_originalImage2)
            (if (not (null (jm_getImage_0 l_originalImmutableImage)))
                (progn
                (setf l_imageData2 (jm_getImageData_0 (slot-value l_originalImmutableImage 'f_image)))
                (if (and (> l_width 0) (> l_height 0))
                    (progn
                    (setf l_imageData (jm_scaledTo_2 l_imageData2 l_width l_height))
                    (setf l_image (SwtImmutableImage.jnew_2 (jm_getName_0 l_originalImage) (SwtDeviceComponent.jm_createImage_1 l_imageData))))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_UNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
                    (setf l_image (SwtImmutableImage.jnew_2 (jm_getName_0 l_originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 l_originalImmutableImage))))))
                (progn
                (setf l_image (SwtImmutableImage.jnew_2 (jm_getName_0 l_originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 l_originalImmutableImage)))))))
        (setf l_image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.lexicalField this 'f_openGLUtil) l_image))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImage2_4) (cl-defgeneric jm_createImage2_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createImage2_4 ((this ImageCopyUtil) l_originalImage l_width l_height l_mutable)
  (let (l_originalImage2 l_image l_originalImmutableImage l_imageData2 l_imageData l_originalMutableImage l_displayInfoSingleton l_openGLESImage l_openGLESImageProperties l_openGLESDeviceImageTranslate l_openGLWidth l_openGLHeight)
    (cl-block jreturn
        (setf l_originalImage2 l_originalImage)
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_originalImage)))
        (setf l_image nil)
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
            (if (>= (jm_getType_0 l_originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_originalImage))
                (setf l_openGLESImageProperties (slot-value l_openGLESImage 'f_openGLESImageProperties))
                (setf l_openGLWidth (jm_getWidth_0 (slot-value l_openGLESImage 'f_openGLBitmap)))
                (setf l_openGLHeight (jm_getHeight_0 (slot-value l_openGLESImage 'f_openGLBitmap)))
                (setf (slot-value l_openGLESImageProperties 'f_scaleX2) (/ (float l_width) (float l_openGLWidth)))
                (setf (slot-value l_openGLESImageProperties 'f_scaleX) (slot-value l_openGLESImageProperties 'f_scaleX2))
                (setf (slot-value l_openGLESImageProperties 'f_scaleY2) (/ (float l_height) (float l_openGLHeight)))
                (setf (slot-value l_openGLESImageProperties 'f_scaleY) (slot-value l_openGLESImageProperties 'f_scaleY2))
                (setf (slot-value l_openGLESImageProperties 'f_scaleX) (* (slot-value l_openGLESImageProperties 'f_scaleX) 0.75))
                (setf (slot-value l_openGLESImageProperties 'f_scaleY) (* (slot-value l_openGLESImageProperties 'f_scaleY) 0.75))
                (if (/= (JR.rem (jm_getHeight_0 l_originalImage) 2) 0)
                    (progn
                    (setf (slot-value l_openGLESImageProperties 'f_scaleX2) (+ (slot-value l_openGLESImageProperties 'f_scaleX2) (/ 1.0 (float l_openGLWidth))))
                    (setf (slot-value l_openGLESImageProperties 'f_scaleY2) (+ (slot-value l_openGLESImageProperties 'f_scaleY2) (/ 1.0 (float l_openGLHeight))))))
                (setf l_image (SwtOpenGLESImageBridge.jm_asImage_1 l_openGLESImage)))
                (progn
                (setf l_image l_originalImage)
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 (SwtOpenGLESImageBridge.jm_addImage_2 (JR.lexicalField this 'f_openGLUtil) l_image)))
                (setf l_openGLESImageProperties (slot-value l_openGLESImage 'f_openGLESImageProperties))
                (setf (slot-value l_openGLESImageProperties 'f_scaleX2) (/ (float l_width) (float (jm_getWidth_0 l_openGLESImage))))
                (setf (slot-value l_openGLESImageProperties 'f_scaleX) (slot-value l_openGLESImageProperties 'f_scaleX2))
                (setf (slot-value l_openGLESImageProperties 'f_scaleY2) (/ (float l_height) (float (jm_getHeight_0 l_openGLESImage))))
                (setf (slot-value l_openGLESImageProperties 'f_scaleY) (slot-value l_openGLESImageProperties 'f_scaleY2))
                (if (jm_startsWith_1 (jm_getName_0 l_image) (JR.lexicalField this 'f_INFORMATION))
                    (progn
                    (setf (slot-value l_openGLESImage 'f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate.jnew_0))
                    (setf l_openGLESDeviceImageTranslate (slot-value l_openGLESImage 'f_openGLESImageTranslate))
                    (setf (slot-value l_openGLESDeviceImageTranslate 'f_translateX) (/ (/ (float (jm_getLastWidth_0 l_displayInfoSingleton)) 1.4) (slot-value l_openGLESImageProperties 'f_scaleX)))
                    (setf (slot-value l_openGLESDeviceImageTranslate 'f_translateY) (/ (float (JR.idiv (jm_getLastHeight_0 l_displayInfoSingleton) 4)) (slot-value l_openGLESImageProperties 'f_scaleY)))
                    (setf (slot-value l_openGLESImageProperties 'f_scaleX) (* (slot-value l_openGLESImageProperties 'f_scaleX) 0.25))
                    (setf (slot-value l_openGLESImageProperties 'f_scaleY) (* (slot-value l_openGLESImageProperties 'f_scaleY) 0.25)))
                    (progn
                    (setf (slot-value l_openGLESImageProperties 'f_scaleX) (* (slot-value l_openGLESImageProperties 'f_scaleX) 0.75))
                    (setf (slot-value l_openGLESImageProperties 'f_scaleY) (* (slot-value l_openGLESImageProperties 'f_scaleY) 0.75))
                    (if (jm_startsWith_1 (jm_getName_0 l_image) (JR.lexicalField this 'f_LEADERBOARD))
                        (progn
                        (setf (slot-value l_openGLESImage 'f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate.jnew_0))
                        (setf l_openGLESDeviceImageTranslate (slot-value l_openGLESImage 'f_openGLESImageTranslate))
                        (setf (slot-value l_openGLESDeviceImageTranslate 'f_translateX) (/ (float (JR.idiv (JR.i32 (- (jm_getLastWidth_0 l_displayInfoSingleton))) 40)) (slot-value l_openGLESImageProperties 'f_scaleX)))))
                    (if (jm_startsWith_1 (jm_getName_0 l_image) (JR.lexicalField this 'f_LEADERBOARD))
                        (progn
                        nil)
                        (progn
                        (setf (slot-value l_openGLESImageProperties 'f_scaleX) 1.0)
                        (setf (slot-value l_openGLESImageProperties 'f_scaleY) 1.0)))))
                (setf l_image (SwtOpenGLESImageBridge.jm_asImage_1 l_openGLESImage)))))
            (progn
            (if (and (jm_isMutable_0 l_originalImage2) l_mutable)
                (progn
                (setf l_originalMutableImage l_originalImage2)
                (if (not (null (jm_getImage_0 l_originalMutableImage)))
                    (progn
                    (setf l_imageData2 (jm_getImageData_0 (slot-value l_originalMutableImage 'f_image)))
                    (setf l_imageData (jm_scaledTo_2 l_imageData2 l_width l_height))
                    (setf l_image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 l_imageData))))
                    (progn
                    (setf l_image (SwtMutableImage.jnew_2 (jm_getName_0 l_originalMutableImage) (PostLoadSwtMutableImageProcessor.jnew_1 l_originalMutableImage))))))
                (progn
                (setf l_originalImmutableImage l_originalImage2)
                (if (not (null (jm_getImage_0 l_originalImmutableImage)))
                    (progn
                    (setf l_imageData2 (jm_getImageData_0 (slot-value l_originalImmutableImage 'f_image)))
                    (setf l_imageData (jm_scaledTo_2 l_imageData2 l_width l_height))
                    (setf l_image (SwtImmutableImage.jnew_2 (jm_getName_0 l_originalImage) (SwtDeviceComponent.jm_createImage_1 l_imageData))))
                    (progn
                    (setf l_image (SwtImmutableImage.jnew_2 (jm_getName_0 l_originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 l_originalImmutableImage)))))))
            (setf l_image (SwtOpenGLESImageBridge.jm_addImage_2 (JR.lexicalField this 'f_openGLUtil) l_image))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImageScale_3) (cl-defgeneric jm_createImageScale_3 (this p1 p2 p3)))
(cl-defmethod jm_createImageScale_3 ((this ImageCopyUtil) l_originalImage l_canvasScale l_resize)
  (let (l_newWidth l_newHeight l_image l_originalImmutableImage l_originalImageData l_halfWidthDelta l_halfHeightDelta l_originalPixelArray l_newPixelArray l_width l_height l_i l_index2 l_index l_mutableImage2)
    (cl-block jreturn
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_originalImage)))
        (setf l_newWidth (JR.i32 (* (float (jm_getWidth_0 l_originalImage)) l_canvasScale)))
        (setf l_newHeight (JR.i32 (* (float (jm_getHeight_0 l_originalImage)) l_canvasScale)))
        (if l_resize
            (progn
            (if (< l_newWidth l_newHeight)
                (progn
                (setf l_newWidth l_newHeight)))
            (if (< l_newHeight l_newWidth)
                (progn
                (setf l_newHeight l_newWidth)))))
        (setf l_image (jm_createImageWH_4 this l_originalImage l_newWidth l_newHeight t))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_originalImageData (jm_getImageData_0 (jm_getImage_0 l_originalImage)))
            (setf l_mutableImage2 l_image)
            (setf l_halfWidthDelta (JR.idiv (JR.i32 (- l_newWidth (jm_getWidth_0 l_originalImage))) 2))
            (setf l_halfHeightDelta (JR.idiv (JR.i32 (- l_newHeight (jm_getHeight_0 l_originalImage))) 2))
            (setf l_originalPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage))))))
            (setf l_newPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))))))
            (setf l_width (jm_getWidth_0 l_originalImage))
            (setf l_height (jm_getHeight_0 l_originalImage))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_height)
                    (cl-block jcontinue
                (jm_getPixels_5 l_originalImageData 0 l_i l_width l_originalPixelArray (JR.i32 (* l_i l_width))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (progn
                (setf l_index l_halfWidthDelta)
                (cl-block jbreak (while (< l_index l_width)
                    (cl-block jcontinue
                (progn
                    (setf l_index2 l_halfHeightDelta)
                    (cl-block jbreak (while (< l_index2 l_height)
                        (cl-block jcontinue
                    (setf (aref l_newPixelArray (JR.i32 (+ l_index (JR.i32 (* l_index2 l_width))))) (aref l_originalPixelArray (JR.i32 (+ (JR.i32 (- l_index l_halfWidthDelta)) (JR.i32 (* (JR.i32 (- l_index2 l_halfHeightDelta)) l_width)))))))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_setPixels_5 (jm_getImageData_0 (jm_getImage_0 l_mutableImage2)) 0 0 (jm_getWidth_0 l_image) l_newPixelArray 0)
            (cl-return-from jreturn l_image))
            (progn
            (setf l_originalImmutableImage l_image)
            (setf l_originalImageData (jm_getImageData_0 (jm_getImage_0 l_originalImage)))
            (setf l_halfWidthDelta (JR.idiv (JR.i32 (- l_newWidth (jm_getWidth_0 l_originalImage))) 2))
            (setf l_halfHeightDelta (JR.idiv (JR.i32 (- l_newHeight (jm_getHeight_0 l_originalImage))) 2))
            (setf l_originalPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage))))))
            (setf l_newPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))))))
            (setf l_width (jm_getWidth_0 l_originalImage))
            (setf l_height (jm_getHeight_0 l_originalImage))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_height)
                    (cl-block jcontinue
                (jm_getPixels_5 l_originalImageData 0 l_i l_width l_originalPixelArray (JR.i32 (* l_i l_width))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (progn
                (setf l_index l_halfWidthDelta)
                (cl-block jbreak (while (< l_index l_width)
                    (cl-block jcontinue
                (progn
                    (setf l_index2 l_halfHeightDelta)
                    (cl-block jbreak (while (< l_index2 l_height)
                        (cl-block jcontinue
                    (setf (aref l_newPixelArray (JR.i32 (+ l_index (JR.i32 (* l_index2 l_width))))) (aref l_originalPixelArray (JR.i32 (+ (JR.i32 (- l_index l_halfWidthDelta)) (JR.i32 (* (JR.i32 (- l_index2 l_halfHeightDelta)) l_width)))))))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_setPixels_5 (jm_getImageData_0 (jm_getImage_0 l_originalImmutableImage)) 0 0 (jm_getWidth_0 l_image) l_newPixelArray 0)
            (cl-return-from jreturn l_image))))))


(JR.classPackage "ImageCopyUtil" "org.allbinary.media.image")

