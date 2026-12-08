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
;;;; package org.allbinary.game.displayable.canvas

(defclass NoMenuInputProcessor (BasicMenuInputProcessor)
  ())

(defvar NoMenuInputProcessor.jcell_SINGLETON :jnone)
(defun NoMenuInputProcessor.jstatic_SINGLETON ()
  (when (eq NoMenuInputProcessor.jcell_SINGLETON :jnone) (setq NoMenuInputProcessor.jcell_SINGLETON nil) (setq NoMenuInputProcessor.jcell_SINGLETON (NoMenuInputProcessor.jnew_0)))
  NoMenuInputProcessor.jcell_SINGLETON)
(defun NoMenuInputProcessor.jset_SINGLETON (value) (setq NoMenuInputProcessor.jcell_SINGLETON value))
(gv-define-simple-setter NoMenuInputProcessor.jstatic_SINGLETON NoMenuInputProcessor.jset_SINGLETON)

    
(defun NoMenuInputProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoMenuInputProcessor.jstatic_SINGLETON)))))

    
(defun NoMenuInputProcessor.jnew_0 ()
  (let ((this (make-instance 'NoMenuInputProcessor)))
    (NoMenuInputProcessor.jinit_0 this)
    this))

(defun NoMenuInputProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicMenuInputProcessor" 3 this (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (JR.i32 (- 1)) (NullCanvas.jstatic_NULL_CANVAS)) nil)))
  this)

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this NoMenuInputProcessor) l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this NoMenuInputProcessor) l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this NoMenuInputProcessor) l_motionGestureEvent)
  (if (or (and l_motionGestureEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'MotionGestureEvent) (not (JR.instanceOf l_motionGestureEvent 'MotionGestureEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "NoMenuInputProcessor" "BasicMenuInputProcessor")


(JR.classPackage "NoMenuInputProcessor" "org.allbinary.game.displayable.canvas")

