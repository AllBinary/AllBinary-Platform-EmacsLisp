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
  ((f_imageUtil :initform nil)
   (f_imageJ2SEUtil :initform nil)
   (f_imageCreationUtil :initform nil)))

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
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageJ2SEUtil) (ImageJ2SEUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCreationUtil) (ImageCreationUtil.jm_getInstance_0))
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
  (let (l_width l_height l_scaleX l_scaleY l_image)
    (cl-block jreturn
        (setf l_width (jm_getWidth_0 l_originalImage))
        (setf l_height (jm_getHeight_0 l_originalImage))
        (setf l_scaleX (/ l_scaleNominatorX l_scaleDenominatorX))
        (setf l_scaleY (/ l_scaleNominatorY l_scaleDenominatorY))
        (setf l_image nil)
        (if l_cached
            (progn
            (setf l_image (jm_get_3 l_imageCache (JR.className this) (JR.i32 (* (float l_width) l_scaleX)) (JR.i32 (* (float l_height) l_scaleY)))))
            (progn
            (setf l_image (jm_get_3 l_imageCache "createImage" (JR.i32 (* (float l_width) l_scaleX)) (JR.i32 (* (float l_height) l_scaleY))))))
        (jm_scale_5 this l_originalImage l_image l_scaleX l_scaleY t)
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_scale2_8) (cl-defgeneric jm_scale2_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_scale2_8 ((this ImageScaleUtil) l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn
        (if (or (> (* l_maxScaleX (float (jm_getWidth_0 l_originalImage))) (float (jm_getWidth_0 (aref l_originalImageArray 0)))) (> (* l_maxScaleY (float (jm_getHeight_0 l_originalImage))) (float (jm_getHeight_0 (aref l_originalImageArray 0)))))
            (progn
            (setf (aref l_originalImageArray 0) (jm_createImage_4 (JR.lexicalField this 'f_imageCreationUtil) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage) l_maxScaleX l_maxScaleY))))
        (jm_scale_5 this l_originalImage (aref l_originalImageArray 0) l_scaleX l_scaleY nil))))

    
(unless (fboundp 'jm_scale_5) (cl-defgeneric jm_scale_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_scale_5 ((this ImageScaleUtil) l_originalImage l_newMaxSizeImage l_scaleX l_scaleY l_clear)
  (let (l_bufferedImage l_newBufferedImage l_at l_g)
    (cl-block jreturn
        (setf l_bufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_originalImage))
        (setf l_newBufferedImage (jm_getBufferedImage_1 (JR.lexicalField this 'f_imageUtil) l_newMaxSizeImage))
        (setf l_at (AffineTransform.jm_getScaleInstance_2 l_scaleX l_scaleY))
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (if l_clear
            (progn
            (jm_setBackground_1 l_g (slot-value (JR.lexicalField this 'f_imageJ2SEUtil) 'f_TRANSPARENT_COLOR))
            (jm_clearRect_4 l_g 0 0 (jm_getWidth_0 l_newBufferedImage) (jm_getHeight_0 l_newBufferedImage))))
        (jm_drawRenderedImage_2 l_g l_bufferedImage l_at)
        (jm_dispose_0 l_g))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

