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

(defclass ArtificialIntelligence (JObject)
  ())

(JR.registerInterfaces (quote ArtificialIntelligence) (quote (ArtificialIntelligenceInterface )))

(defvar ArtificialIntelligence.jcell_AI_ID :jnone)
(defun ArtificialIntelligence.jstatic_AI_ID ()
  (when (eq ArtificialIntelligence.jcell_AI_ID :jnone) (setq ArtificialIntelligence.jcell_AI_ID 0) (setq ArtificialIntelligence.jcell_AI_ID 2))
  ArtificialIntelligence.jcell_AI_ID)
(defun ArtificialIntelligence.jset_AI_ID (value) (setq ArtificialIntelligence.jcell_AI_ID value))
(gv-define-simple-setter ArtificialIntelligence.jstatic_AI_ID ArtificialIntelligence.jset_AI_ID)

(defvar ArtificialIntelligence.jcell_instance :jnone)
(defun ArtificialIntelligence.jstatic_instance ()
  (when (eq ArtificialIntelligence.jcell_instance :jnone) (setq ArtificialIntelligence.jcell_instance nil) (setq ArtificialIntelligence.jcell_instance (ArtificialIntelligence.jnew_0)))
  ArtificialIntelligence.jcell_instance)
(defun ArtificialIntelligence.jset_instance (value) (setq ArtificialIntelligence.jcell_instance value))
(gv-define-simple-setter ArtificialIntelligence.jstatic_instance ArtificialIntelligence.jset_instance)

    
(defun ArtificialIntelligence.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ArtificialIntelligence.jstatic_instance)))))

    
(defun ArtificialIntelligence.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligence)))
    (ArtificialIntelligence.jinit_0 this)
    this))

(defun ArtificialIntelligence.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this ArtificialIntelligence) l_layerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this ArtificialIntelligence))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))
(JR.inheritStatics "ArtificialIntelligence" "ArtificialIntelligenceInterface")


(JR.classPackage "ArtificialIntelligence" "org.allbinary.ai")

