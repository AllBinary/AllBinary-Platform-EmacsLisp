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
;;;; package org.allbinary.ai

(defclass ArtificialIntelligenceInterface (JObject)
  ())

(JR.registerInterfaces (quote ArtificialIntelligenceInterface) (quote (IdentifierInterface )))

(defun ArtificialIntelligenceInterface.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligenceInterface)))
    (ArtificialIntelligenceInterface.jinit_0 this)
    this))

(defun ArtificialIntelligenceInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this ArtificialIntelligenceInterface) l_layerManager)
  (JR.throw (JR.newException "AbstractMethodError" "processAI")))
(JR.inheritStatics "ArtificialIntelligenceInterface" "IdentifierInterface")


(JR.classPackage "ArtificialIntelligenceInterface" "org.allbinary.ai")

