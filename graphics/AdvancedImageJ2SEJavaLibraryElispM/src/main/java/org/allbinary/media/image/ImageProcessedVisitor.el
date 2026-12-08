;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass ImageProcessedVisitor (JObject)
  ())

(JR.registerInterfaces (quote ImageProcessedVisitor) (quote (ImageProcessorInputCompositeInterface )))

(defun ImageProcessedVisitor.jnew_0 ()
  (let ((this (make-instance 'ImageProcessedVisitor)))
    (ImageProcessedVisitor.jinit_0 this)
    this))

(defun ImageProcessedVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this ImageProcessedVisitor) l_generatedBufferedImage l_nameEnding l_index)
  (JR.throw (JR.newException "AbstractMethodError" "visit")))
(JR.inheritStatics "ImageProcessedVisitor" "ImageProcessorInputCompositeInterface")


(JR.classPackage "ImageProcessedVisitor" "org.allbinary.media.image")

