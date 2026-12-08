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
;;;; package org.allbinary.ai

(defclass ArtificialIntelligenceFactory (JObject)
  ())

(JR.registerInterfaces (quote ArtificialIntelligenceFactory) (quote (ArtificialIntelligenceFactoryInterface )))

(defun ArtificialIntelligenceFactory.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligenceFactory)))
    (ArtificialIntelligenceFactory.jinit_0 this)
    this))

(defun ArtificialIntelligenceFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ArtificialIntelligenceFactory) l_anyType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "ArtificialIntelligenceFactory" "ArtificialIntelligenceFactoryInterface")


(JR.classPackage "ArtificialIntelligenceFactory" "org.allbinary.ai")

