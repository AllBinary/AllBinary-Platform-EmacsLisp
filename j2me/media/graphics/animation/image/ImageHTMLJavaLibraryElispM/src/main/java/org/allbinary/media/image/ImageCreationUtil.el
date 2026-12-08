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

(defclass ImageCreationUtil (JObject)
  ())

(defvar ImageCreationUtil.jcell_instance :jnone)
(defun ImageCreationUtil.jstatic_instance ()
  (when (eq ImageCreationUtil.jcell_instance :jnone) (setq ImageCreationUtil.jcell_instance nil) (setq ImageCreationUtil.jcell_instance (ImageCreationUtil.jnew_0)))
  ImageCreationUtil.jcell_instance)
(defun ImageCreationUtil.jset_instance (value) (setq ImageCreationUtil.jcell_instance value))
(gv-define-simple-setter ImageCreationUtil.jstatic_instance ImageCreationUtil.jset_instance)

    
(defun ImageCreationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageCreationUtil.jstatic_instance)))))

    
(defun ImageCreationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCreationUtil)))
    (ImageCreationUtil.jinit_0 this)
    this))

(defun ImageCreationUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImageWH_2) (cl-defgeneric jm_createImageWH_2 (this p1 p2)))
(cl-defmethod jm_createImageWH_2 ((this ImageCreationUtil) l_width l_height)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_get_3 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.className this) l_width l_height))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImage_4) (cl-defgeneric jm_createImage_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createImage_4 ((this ImageCreationUtil) l_width l_height l_maxScaleX l_maxScaleY)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_get_3 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.className this) (JR.i32 (+ (JR.i32 (* (float l_width) l_maxScaleX)) 1)) (JR.i32 (+ (JR.i32 (* (float l_height) l_maxScaleY)) 1))))
        (cl-return-from jreturn l_image))))


(JR.classPackage "ImageCreationUtil" "org.allbinary.media.image")

