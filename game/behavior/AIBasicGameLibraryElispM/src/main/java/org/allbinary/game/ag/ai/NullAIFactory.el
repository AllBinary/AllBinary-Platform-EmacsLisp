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
;;;; package org.allbinary.game.ag.ai

(defclass NullAIFactory (JObject)
  ())

(JR.registerInterfaces (quote NullAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defvar NullAIFactory.jcell_NULL_AI :jnone)
(defun NullAIFactory.jstatic_NULL_AI ()
  (when (eq NullAIFactory.jcell_NULL_AI :jnone) (setq NullAIFactory.jcell_NULL_AI nil) (setq NullAIFactory.jcell_NULL_AI (NullAI.jnew_0)))
  NullAIFactory.jcell_NULL_AI)
(defun NullAIFactory.jset_NULL_AI (value) (setq NullAIFactory.jcell_NULL_AI value))
(gv-define-simple-setter NullAIFactory.jstatic_NULL_AI NullAIFactory.jset_NULL_AI)

(defun NullAIFactory.jnew_0 ()
  (let ((this (make-instance 'NullAIFactory)))
    (NullAIFactory.jinit_0 this)
    this))

(defun NullAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this NullAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullAIFactory.jstatic_NULL_AI)))))

    
(defun NullAIFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullAIFactory.jstatic_NULL_AI)))))
(JR.inheritStatics "NullAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "NullAIFactory" "org.allbinary.game.ag.ai")

