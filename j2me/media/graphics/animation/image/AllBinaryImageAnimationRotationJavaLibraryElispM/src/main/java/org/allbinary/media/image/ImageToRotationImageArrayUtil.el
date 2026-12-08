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

(defclass ImageToRotationImageArrayUtil (JObject)
  ())

(defvar ImageToRotationImageArrayUtil.jcell_instance :jnone)
(defun ImageToRotationImageArrayUtil.jstatic_instance ()
  (when (eq ImageToRotationImageArrayUtil.jcell_instance :jnone) (setq ImageToRotationImageArrayUtil.jcell_instance nil) (setq ImageToRotationImageArrayUtil.jcell_instance (ImageToRotationImageArrayUtil.jnew_0)))
  ImageToRotationImageArrayUtil.jcell_instance)
(defun ImageToRotationImageArrayUtil.jset_instance (value) (setq ImageToRotationImageArrayUtil.jcell_instance value))
(gv-define-simple-setter ImageToRotationImageArrayUtil.jstatic_instance ImageToRotationImageArrayUtil.jset_instance)

    
(defun ImageToRotationImageArrayUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageToRotationImageArrayUtil.jstatic_instance)))))

    
(defun ImageToRotationImageArrayUtil.jnew_0 ()
  (let ((this (make-instance 'ImageToRotationImageArrayUtil)))
    (ImageToRotationImageArrayUtil.jinit_0 this)
    this))

(defun ImageToRotationImageArrayUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_generate_3) (cl-defgeneric jm_generate_3 (this p1 p2 p3)))
(cl-defmethod jm_generate_3 ((this ImageToRotationImageArrayUtil) l_image l_angleIncrement l_totalAngle)
  (let (l_imageRotationUtil l_totalFrames l_imageArray l_index)
    (cl-block jreturn
        (setf l_imageRotationUtil (ImageRotationUtil.jm_getInstance_0))
        (setf l_totalFrames (JR.idiv l_totalAngle l_angleIncrement))
        (setf l_imageArray (JR.newArray nil l_totalFrames))
        (setf (aref l_imageArray 0) l_image)
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_totalFrames)
                (cl-block jcontinue
            (setf (aref l_imageArray l_index) (jm_createRotatedImage_2 l_imageRotationUtil l_image (JR.i32 (* l_index l_angleIncrement)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_imageArray))))


(JR.classPackage "ImageToRotationImageArrayUtil" "org.allbinary.media.image")

