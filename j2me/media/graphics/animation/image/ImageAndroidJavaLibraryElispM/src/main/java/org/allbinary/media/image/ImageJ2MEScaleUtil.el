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
  ())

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
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_scaleArray_3) (cl-defgeneric jm_scaleArray_3 (this p1 p2 p3)))
(cl-defmethod jm_scaleArray_3 ((this ImageJ2MEScaleUtil) l_images l_width l_height)
  (let (l_image l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_images))
                (cl-block jcontinue
            (setf l_image (aref l_images l_index))
            (setf (aref l_images l_index) (jm_createImage2_7 (ImageScaleUtil.jm_getInstance_0) (GameFeatureImageCacheFactory.jm_getInstance_0) l_image (/ (float l_width) 2.0) (float (jm_getWidth_0 l_image)) (float l_height) (float (jm_getHeight_0 l_image)) nil)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_images))))

    
(unless (fboundp 'jm_scale_3) (cl-defgeneric jm_scale_3 (this p1 p2 p3)))
(cl-defmethod jm_scale_3 ((this ImageJ2MEScaleUtil) l_image l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage2_7 (ImageScaleUtil.jm_getInstance_0) (GameFeatureImageCacheFactory.jm_getInstance_0) l_image (float l_width) (float (jm_getWidth_0 l_image)) (float l_height) (float (jm_getHeight_0 l_image)) nil)))))


(JR.classPackage "ImageJ2MEScaleUtil" "org.allbinary.media.image")

