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
  ((f_imageSwtRotationUtil :initform nil)
   (f_features :initform nil)))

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
    (setf (slot-value this 'f_imageSwtRotationUtil) (ImageSwtRotationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_rotateImage_3) (cl-defgeneric jm_rotateImage_3 (this p1 p2 p3)))
(cl-defmethod jm_rotateImage_3 ((this ImageRotationUtil) l_originalImage l_image l_totalAngle)
  (let (l_originalImage2 l_openGLESImage l_originalSwtImage l_gc l_copySwtImage l_swtImage)
    (cl-block jreturn
        (setf l_originalImage2 l_originalImage)
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 l_image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf l_openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 l_image))
                (setf (slot-value (slot-value l_openGLESImage 'f_openGLESImageProperties) 'f_angle) l_totalAngle)
                (cl-return-from jreturn))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat (JR.concat (JR.concat "OpenGL but image is: " (JR.str l_image)) " type: ") (JR.str (jm_getType_0 l_image))) this "rotateImage")))))
        (setf l_originalSwtImage (jm_getImage_0 l_originalImage2))
        (setf l_gc nil)
        (setf l_copySwtImage nil)
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_swtImage l_image)
            (setf l_copySwtImage (jm_getImage_0 l_swtImage))
            (setf l_gc (jm_getGc_0 l_swtImage))
            (jm_rotateImage_4 (JR.lexicalField this 'f_imageSwtRotationUtil) l_originalSwtImage l_copySwtImage l_gc l_totalAngle))
            (progn
            (PreLogUtil.jm_put_3 (JR.concat "No rotation for: " (jm_toString_0 l_image)) this "rotateImage"))))))

    
(unless (fboundp 'jm_createRotatedImage_2) (cl-defgeneric jm_createRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) l_originalImage l_rotationInDegrees)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_originalImage))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

