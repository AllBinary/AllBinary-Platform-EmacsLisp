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

(defclass ImageScaleUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageCopyUtil :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_NO_COPY :initform nil)))

(defvar ImageScaleUtil.jcell_instance :jnone)
(defun ImageScaleUtil.jstatic_instance ()
  (when (eq ImageScaleUtil.jcell_instance :jnone) (setq ImageScaleUtil.jcell_instance nil) (setq ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(defun ImageScaleUtil.jset_instance (value) (setq ImageScaleUtil.jcell_instance value))
(gv-define-simple-setter ImageScaleUtil.jstatic_instance ImageScaleUtil.jset_instance)

    
(defun ImageScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageScaleUtil.jstatic_instance)))))

    
(defun ImageScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageScaleUtil)))
    (ImageScaleUtil.jinit_0 this)
    this))

(defun ImageScaleUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImage2_7) (cl-defgeneric jm_createImage2_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_createImage2_7 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage3_8 this l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached t)))))

    
(unless (fboundp 'jm_createImage3_8) (cl-defgeneric jm_createImage3_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_createImage3_8 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached l_mutable)
  (let (l_width l_height l_scaleX l_scaleY l_scaledImage)
    (cl-block jreturn
        (if (not (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_NO_COPY) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (cl-return-from jreturn l_originalImage)))
        (setf l_width (jm_getWidth_0 l_originalImage))
        (setf l_height (jm_getHeight_0 l_originalImage))
        (setf l_scaleX (/ l_scaleNominatorX l_scaleDenominatorX))
        (setf l_scaleY (/ l_scaleNominatorY l_scaleDenominatorY))
        (setf l_scaledImage (jm_createImageWH_4 (JR.lexicalField this 'f_imageCopyUtil) l_originalImage (JR.i32 (* l_scaleX (float l_width))) (JR.i32 (* l_scaleY (float l_height))) l_mutable))
        (cl-return-from jreturn l_scaledImage))))

    
(unless (fboundp 'jm_scale2_8) (cl-defgeneric jm_scale2_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_scale2_8 ((this ImageScaleUtil) l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn
        (jm_scale_9 this l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY t))))

    
(unless (fboundp 'jm_scale_9) (cl-defgeneric jm_scale_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_scale_9 ((this ImageScaleUtil) l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY l_mutable)
  (let (l_width l_height l_scaledImage)
    (cl-block jreturn
        (setf l_width (jm_getWidth_0 l_originalImage))
        (setf l_height (jm_getHeight_0 l_originalImage))
        (setf l_scaledImage (jm_createImageWH_4 (JR.lexicalField this 'f_imageCopyUtil) l_originalImage (JR.i32 (* l_scaleX (float l_width))) (JR.i32 (* l_scaleY (float l_height))) l_mutable))
        (setf (aref l_originalImageArray 0) l_scaledImage))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

