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
   (f_anchor :initform 0)
   (f_imageBasicArrayList :initform nil)
   (f_scaledImageBasicArrayList :initform nil)
   (f_scaleXBasicArrayList :initform nil)
   (f_scaleYBasicArrayList :initform nil)))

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
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    (setf (slot-value this 'f_imageBasicArrayList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_scaledImageBasicArrayList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_scaleXBasicArrayList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_scaleYBasicArrayList) (BasicArrayListD.jnew_0))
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
  (let (l_scaleX l_scaleY)
    (cl-block jreturn
        (setf l_scaleX (/ l_scaleNominatorX l_scaleDenominatorX))
        (setf l_scaleY (/ l_scaleNominatorY l_scaleDenominatorY))
        (cl-return-from jreturn (jm_createImage_5 this l_imageCache l_originalImage l_scaleX l_scaleY l_cached)))))

    
(unless (fboundp 'jm_createImage_5) (cl-defgeneric jm_createImage_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_createImage_5 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleX l_scaleY l_cached)
  (let (l_originalAndroidImage l_originalBitmap l_width l_height l_index l_alreadyAvailable l_scaleX2Float l_scaleX2 l_scaleY2Float l_scaleY2 l_scaledImage)
    (cl-block jreturn
        (setf l_originalAndroidImage l_originalImage)
        (setf l_originalBitmap (jm_getBitmap_0 l_originalAndroidImage))
        (setf l_width (JR.i32 (* (float (jm_getWidth_0 l_originalBitmap)) l_scaleX)))
        (setf l_height (JR.i32 (* (float (jm_getHeight_0 l_originalBitmap)) l_scaleY)))
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_imageBasicArrayList) l_originalImage))
        (setf l_alreadyAvailable nil)
        (if (>= l_index 0)
            (progn
            (setf l_scaleX2Float (jm_get_1 (JR.lexicalField this 'f_scaleXBasicArrayList) l_index))
            (setf l_scaleX2 (jm_floatValue_0 l_scaleX2Float))
            (setf l_scaleY2Float (jm_get_1 (JR.lexicalField this 'f_scaleYBasicArrayList) l_index))
            (setf l_scaleY2 (jm_floatValue_0 l_scaleY2Float))
            (if (and (= l_scaleX2 l_scaleX) (= l_scaleY2 l_scaleY))
                (progn
                (setf l_alreadyAvailable t)))))
        (if l_alreadyAvailable
            (progn
            (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_scaledImageBasicArrayList) l_index)))
            (progn
            (setf l_scaledImage (jm_getScaledImage_7 this l_imageCache l_originalImage l_scaleX l_scaleY l_width l_height l_cached))
            (jm_add_1 (JR.lexicalField this 'f_imageBasicArrayList) l_originalImage)
            (jm_add_1 (JR.lexicalField this 'f_scaledImageBasicArrayList) l_scaledImage)
            (jm_add_1 (JR.lexicalField this 'f_scaleXBasicArrayList) l_scaleX)
            (jm_add_1 (JR.lexicalField this 'f_scaleYBasicArrayList) l_scaleY)
            (cl-return-from jreturn l_scaledImage))))))

    
(unless (fboundp 'jm_getScaledImage_7) (cl-defgeneric jm_getScaledImage_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getScaledImage_7 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleX l_scaleY l_width l_height l_cached)
  (let (l_image l_matrix)
    (cl-block jreturn
        (setf l_image (NullImage.jstatic_NULL_IMAGE))
        (if l_cached
            (progn
            (setf l_image (jm_get_3 l_imageCache (JR.className this) l_width l_height)))
            (progn
            (setf l_image (jm_get_3 l_imageCache (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE_IMAGE) l_width l_height))))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_matrix (Matrix.jnew_0))
            (jm_scale_4 this l_image l_matrix l_scaleX l_scaleY)
            (jm_drawImage_4 (jm_getGraphics_0 l_image) l_originalImage 0 0 (JR.lexicalField this 'f_anchor))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))

    
(unless (fboundp 'jm_scale_4) (cl-defgeneric jm_scale_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_scale_4 ((this ImageScaleUtil) l_image l_matrix l_scaleX l_scaleY)
  (let (l_canvas)
    (cl-block jreturn
        (jm_setScale_2 l_matrix l_scaleX l_scaleY)
        (setf l_canvas (jm_getCanvas_0 l_image))
        (jm_concat_1 l_canvas l_matrix))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

