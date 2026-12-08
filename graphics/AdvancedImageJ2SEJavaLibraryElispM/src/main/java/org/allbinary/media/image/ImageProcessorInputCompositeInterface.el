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

(defclass ImageProcessorInputCompositeInterface (JObject)
  ())

(defun ImageProcessorInputCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'ImageProcessorInputCompositeInterface)))
    (ImageProcessorInputCompositeInterface.jinit_0 this)
    this))

(defun ImageProcessorInputCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this ImageProcessorInputCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getImageProcessorInput")))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this ImageProcessorInputCompositeInterface) l_imageProcessorInput)
  (JR.throw (JR.newException "AbstractMethodError" "setImageProcessorInput")))


(JR.classPackage "ImageProcessorInputCompositeInterface" "org.allbinary.media.image")

