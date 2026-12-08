;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2023 AllBinary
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

(defclass ImageJ2MEScaleUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar ImageJ2MEScaleUtil.jcell_instance :jnone)
(defun ImageJ2MEScaleUtil.jstatic_instance ()
  (when (eq ImageJ2MEScaleUtil.jcell_instance :jnone) (setq ImageJ2MEScaleUtil.jcell_instance nil) (setq ImageJ2MEScaleUtil.jcell_instance (ImageJ2MEScaleUtil.jnew_0)))
  ImageJ2MEScaleUtil.jcell_instance)
(defun ImageJ2MEScaleUtil.jset_instance (value) (setq ImageJ2MEScaleUtil.jcell_instance value))
(gv-define-simple-setter ImageJ2MEScaleUtil.jstatic_instance ImageJ2MEScaleUtil.jset_instance)

    
(defun ImageJ2MEScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageJ2MEScaleUtil.jstatic_instance)))))

    
(defun ImageJ2MEScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageJ2MEScaleUtil)))
    (ImageJ2MEScaleUtil.jinit_0 this)
    this))

(defun ImageJ2MEScaleUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_scaleArray_3) (cl-defgeneric jm_scaleArray_3 (this p1 p2 p3)))
(cl-defmethod jm_scaleArray_3 ((this ImageJ2MEScaleUtil) l_images l_width l_height)
  (let (l_scaledImages l_index)
    (cl-block jreturn
        (setf l_scaledImages (JR.newArray nil (length l_images)))
        (progn
            (setf l_index (length l_images))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf (aref l_scaledImages l_index) (jm_scale_3 this (aref l_images l_index) l_width l_height))))))
        (cl-return-from jreturn l_scaledImages))))

    
(unless (fboundp 'jm_scale_3) (cl-defgeneric jm_scale_3 (this p1 p2 p3)))
(cl-defmethod jm_scale_3 ((this ImageJ2MEScaleUtil) l_image l_width l_height)
  (let (l_originalPlayNImage l_originalHTMLImage l_scaledImage l_htmlImage l_scaledPlayNImage l_canvas)
    (cl-block jreturn
        (setf l_originalPlayNImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_originalHTMLImage l_image)
            (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage)))
            (progn
            (setf l_originalHTMLImage l_image)
            (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage))))
        (setf l_scaledImage (Image.jm_createImageWH_2 l_width l_height))
        (setf l_htmlImage l_scaledImage)
        (setf l_scaledPlayNImage (jm_getImage_0 l_htmlImage))
        (setf l_canvas (jm_get_1 (jm_graphics_0 (PlayN.jm_getInstance_0)) l_scaledPlayNImage))
        (jm_drawScale_9 l_canvas l_originalPlayNImage 0 0 (jm_getWidth_0 l_scaledImage) (jm_getHeight_0 l_scaledImage) 0 0 (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))
        (cl-return-from jreturn l_scaledImage))))


(JR.classPackage "ImageJ2MEScaleUtil" "org.allbinary.media.image")

