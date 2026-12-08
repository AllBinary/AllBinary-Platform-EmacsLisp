;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.image

;ImageCacheBaseJavaLibrary - J2ME
(defclass ImageFactory (JObject)
  ())

(defvar ImageFactory.jcell_instance :jnone)
(defun ImageFactory.jstatic_instance ()
  (when (eq ImageFactory.jcell_instance :jnone) (setq ImageFactory.jcell_instance nil) (setq ImageFactory.jcell_instance (ImageFactory.jnew_0)))
  ImageFactory.jcell_instance)
(defun ImageFactory.jset_instance (value) (setq ImageFactory.jcell_instance value))
(gv-define-simple-setter ImageFactory.jstatic_instance ImageFactory.jset_instance)

(defun ImageFactory.jnew_0 ()
  (let ((this (make-instance 'ImageFactory)))
    (ImageFactory.jinit_0 this)
    this))

(defun ImageFactory.jinit_0 (this)
  this)

    
(defun ImageFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_createImageUrl_1) (cl-defgeneric jm_createImageUrl_1 (this p1)))
(cl-defmethod jm_createImageUrl_1 ((this ImageFactory) l_url)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Image.jm_createImage_1 l_url)))))

    
(unless (fboundp 'jm_createImage_3) (cl-defgeneric jm_createImage_3 (this p1 p2 p3)))
(cl-defmethod jm_createImage_3 ((this ImageFactory) l_caller l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImageWH_2 (MIDPUtil.jm_getInstance_0) l_width l_height)))))

    
(unless (fboundp 'jm_createImageFromInputStream_2) (cl-defgeneric jm_createImageFromInputStream_2 (this p1 p2)))
(cl-defmethod jm_createImageFromInputStream_2 ((this ImageFactory) l_key l_inputStream)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_createImageFromInputStream_1 (MIDPUtil.jm_getInstance_0) l_inputStream))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImageFromInputStream_1) (cl-defgeneric jm_createImageFromInputStream_1 (this p1)))
(cl-defmethod jm_createImageFromInputStream_1 ((this ImageFactory) l_inputStream)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImageFromInputStream_1 (MIDPUtil.jm_getInstance_0) l_inputStream)))))


(JR.classPackage "ImageFactory" "org.allbinary.image")

