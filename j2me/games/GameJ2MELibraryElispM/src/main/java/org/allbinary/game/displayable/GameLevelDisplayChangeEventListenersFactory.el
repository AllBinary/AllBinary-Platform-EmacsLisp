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
;;;; package org.allbinary.game.displayable

(defclass GameLevelDisplayChangeEventListenersFactory (JObject)
  ((f_list :initform nil)))

(defvar GameLevelDisplayChangeEventListenersFactory.jcell_instance :jnone)
(defun GameLevelDisplayChangeEventListenersFactory.jstatic_instance ()
  (when (eq GameLevelDisplayChangeEventListenersFactory.jcell_instance :jnone) (setq GameLevelDisplayChangeEventListenersFactory.jcell_instance nil) (setq GameLevelDisplayChangeEventListenersFactory.jcell_instance (GameLevelDisplayChangeEventListenersFactory.jnew_0)))
  GameLevelDisplayChangeEventListenersFactory.jcell_instance)
(defun GameLevelDisplayChangeEventListenersFactory.jset_instance (value) (setq GameLevelDisplayChangeEventListenersFactory.jcell_instance value))
(gv-define-simple-setter GameLevelDisplayChangeEventListenersFactory.jstatic_instance GameLevelDisplayChangeEventListenersFactory.jset_instance)

(defun GameLevelDisplayChangeEventListenersFactory.jnew_0 ()
  (let ((this (make-instance 'GameLevelDisplayChangeEventListenersFactory)))
    (GameLevelDisplayChangeEventListenersFactory.jinit_0 this)
    this))

(defun GameLevelDisplayChangeEventListenersFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(defun GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameLevelDisplayChangeEventListenersFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GameLevelDisplayChangeEventListenersFactory) l_displayChangeEventListener)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_displayChangeEventListener)
        (jm_addListenerInterface_1 (DisplayChangeEventHandler.jm_getInstance_0) l_displayChangeEventListener))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this GameLevelDisplayChangeEventListenersFactory))
  (let (l_displayChangeEventHandler l_displayChangeEventListener l_index)
    (cl-block jreturn
        (setf l_displayChangeEventHandler (DisplayChangeEventHandler.jm_getInstance_0))
        (setf l_displayChangeEventListener nil)
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_displayChangeEventListener (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (jm_removeListener_1 l_displayChangeEventHandler l_displayChangeEventListener)))))
        (jm_clear_0 (JR.lexicalField this 'f_list)))))


(JR.classPackage "GameLevelDisplayChangeEventListenersFactory" "org.allbinary.game.displayable")

