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
  ((f_imageJ2SERotationUtil :initform nil)))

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
    (setf (slot-value this 'f_imageJ2SERotationUtil) (ImageJ2SERotationUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_rotateImage_3) (cl-defgeneric jm_rotateImage_3 (this p1 p2 p3)))
(cl-defmethod jm_rotateImage_3 ((this ImageRotationUtil) l_originalImage l_image l_totalAngle)
  (let (l_j2seImage l_newBufferedImage l_originalAwtImage l_originalJ2SEImage)
    (cl-block jreturn
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_j2seImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_j2seImage))
            (setf l_originalAwtImage nil)
            (if (jm_isMutable_0 l_originalImage)
                (progn
                (setf l_originalJ2SEImage l_originalImage)
                (setf l_originalAwtImage (jm_getImage_0 l_originalJ2SEImage)))
                (progn
                (setf l_originalJ2SEImage l_originalImage)
                (setf l_originalAwtImage (jm_getImage_0 l_originalJ2SEImage))))
            (jm_rotateImage_3 (JR.lexicalField this 'f_imageJ2SERotationUtil) l_originalAwtImage l_newBufferedImage l_totalAngle))
            (progn
            (PreLogUtil.jm_putOE_4 "Not Mutable" this "getRotatedImage" (JR.newException "Exception")))))))

    
(unless (fboundp 'jm_createRotatedImage_2) (cl-defgeneric jm_createRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) l_originalImage l_rotationInDegrees)
  (let (l_image l_originalAwtImage l_originalJ2SEImage l_j2seImage l_newBufferedImage l_bufferedImage)
    (cl-block jreturn
        (setf l_image (jm_createImageWH_2 (ImageCreationUtil.jm_getInstance_0) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_originalAwtImage nil)
            (if (jm_isMutable_0 l_originalImage)
                (progn
                (setf l_originalJ2SEImage l_originalImage)
                (setf l_originalAwtImage (jm_getImage_0 l_originalJ2SEImage)))
                (progn
                (setf l_originalJ2SEImage l_originalImage)
                (setf l_originalAwtImage (jm_getImage_0 l_originalJ2SEImage))))
            (setf l_j2seImage l_image)
            (setf l_newBufferedImage (jm_getImage_0 l_j2seImage))
            (setf l_bufferedImage (jm_createRotatedImage_3 (JR.lexicalField this 'f_imageJ2SERotationUtil) l_originalAwtImage l_newBufferedImage l_rotationInDegrees))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

