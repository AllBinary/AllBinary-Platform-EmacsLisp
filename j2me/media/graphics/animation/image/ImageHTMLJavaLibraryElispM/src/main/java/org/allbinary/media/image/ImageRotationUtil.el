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

(defclass ImageRotationUtil (JObject)
  ())

(defvar ImageRotationUtil.jcell_instance :jnone)
(defun ImageRotationUtil.jstatic_instance ()
  (when (eq ImageRotationUtil.jcell_instance :jnone) (setq ImageRotationUtil.jcell_instance nil) (setq ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(defun ImageRotationUtil.jset_instance (value) (setq ImageRotationUtil.jcell_instance value))
(gv-define-simple-setter ImageRotationUtil.jstatic_instance ImageRotationUtil.jset_instance)

    
(defun ImageRotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageRotationUtil.jstatic_instance)))))

    
(defun ImageRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageRotationUtil)))
    (ImageRotationUtil.jinit_0 this)
    this))

(defun ImageRotationUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createRotatedImage_2) (cl-defgeneric jm_createRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) l_originalImage l_rotationInDegrees)
  (let (l_image l_originalPlayNImage l_originalHTMLImage l_htmlImage l_canvasImage l_canvasSurface)
    (cl-block jreturn
        (setf l_image (jm_getInstance_2 (ImageCreationUtil.jm_getInstance_0) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_originalPlayNImage nil)
            (if (jm_isMutable_0 l_originalImage)
                (progn
                (setf l_originalHTMLImage l_originalImage)
                (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage)))
                (progn
                (setf l_originalHTMLImage l_originalImage)
                (setf l_originalPlayNImage (jm_getImage_0 l_originalHTMLImage))))
            (setf l_htmlImage l_image)
            (setf l_canvasImage (jm_getImage_0 l_htmlImage))
            (setf l_canvasSurface (jm_getCanvasSurface_1 l_htmlImage l_canvasImage))
            (jm_translate_2 l_canvasSurface (JR.idiv (jm_width_0 l_originalPlayNImage) 2) (JR.idiv (jm_height_0 l_originalPlayNImage) 2))
            (jm_rotate_1 l_canvasSurface (float (JR.math_toRadians l_rotationInDegrees)))
            (jm_drawImage_3 l_canvasSurface l_originalPlayNImage (JR.idiv (JR.i32 (- (jm_width_0 l_originalPlayNImage))) 2) (JR.idiv (JR.i32 (- (jm_height_0 l_originalPlayNImage))) 2))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

