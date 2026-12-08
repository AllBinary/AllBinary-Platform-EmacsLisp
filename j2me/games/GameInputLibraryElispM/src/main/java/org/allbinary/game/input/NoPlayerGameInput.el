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
;;;; package org.allbinary.game.input

(defclass NoPlayerGameInput (PlayerGameInput)
  ())

(defvar NoPlayerGameInput.jcell_SINGLETON :jnone)
(defun NoPlayerGameInput.jstatic_SINGLETON ()
  (when (eq NoPlayerGameInput.jcell_SINGLETON :jnone) (setq NoPlayerGameInput.jcell_SINGLETON nil) (setq NoPlayerGameInput.jcell_SINGLETON (NoPlayerGameInput.jnew_0)))
  NoPlayerGameInput.jcell_SINGLETON)
(defun NoPlayerGameInput.jset_SINGLETON (value) (setq NoPlayerGameInput.jcell_SINGLETON value))
(gv-define-simple-setter NoPlayerGameInput.jstatic_SINGLETON NoPlayerGameInput.jset_SINGLETON)

    
(defun NoPlayerGameInput.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoPlayerGameInput.jstatic_SINGLETON)))))

    
(defun NoPlayerGameInput.jnew_0 ()
  (let ((this (make-instance 'NoPlayerGameInput)))
    (NoPlayerGameInput.jinit_0 this)
    this))

(defun NoPlayerGameInput.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1))) nil)))
  this)

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this NoPlayerGameInput) l_gameKeyEvent)
  (if (or (and l_gameKeyEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameKeyEvent) (not (JR.instanceOf l_gameKeyEvent 'GameKeyEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this NoPlayerGameInput) l_gameKeyEvent)
  (if (or (and l_gameKeyEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameKeyEvent) (not (JR.instanceOf l_gameKeyEvent 'GameKeyEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "NoPlayerGameInput" "PlayerGameInput")


(JR.classPackage "NoPlayerGameInput" "org.allbinary.game.input")

