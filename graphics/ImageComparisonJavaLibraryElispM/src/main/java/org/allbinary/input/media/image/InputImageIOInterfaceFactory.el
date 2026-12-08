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
;;;; package org.allbinary.input.media.image

(defclass InputImageIOInterfaceFactory (JObject)
  ())

    
(defun InputImageIOInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'InputImageIOInterfaceFactory)))
    (InputImageIOInterfaceFactory.jinit_0 this)
    this))

(defun InputImageIOInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputImageIOInterfaceFactory.jm_getInstance_1 (l_imageType)
  (let ()
    (cl-block jreturn
        (if (eq l_imageType (InputImageType.jstatic_CAPTURE))
            (progn
            (cl-return-from jreturn (CapturedImageInputOutput.jnew_0)))
            (if (eq l_imageType (InputImageType.jstatic_COMPARISON))
            (progn
            (cl-return-from jreturn (ComparisonImageInputOutput.jnew_0)))
            (if (eq l_imageType (InputImageType.jstatic_MOTION))
            (progn
            (cl-return-from jreturn (MotionRectanglesImageInputOutput.jnew_0)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "No ImageIOInterface for: " (jm_toString_0 l_imageType)))))))))))


(JR.classPackage "InputImageIOInterfaceFactory" "org.allbinary.input.media.image")

