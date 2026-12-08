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

(defclass ArtificialIntelligenceTransitionInterface (JObject)
  ())

(defun ArtificialIntelligenceTransitionInterface.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligenceTransitionInterface)))
    (ArtificialIntelligenceTransitionInterface.jinit_0 this)
    this))

(defun ArtificialIntelligenceTransitionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_transition_0) (cl-defgeneric jm_transition_0 (this)))
(cl-defmethod jm_transition_0 ((this ArtificialIntelligenceTransitionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "transition")))


(JR.classPackage "ArtificialIntelligenceTransitionInterface" "org.allbinary.ai")

