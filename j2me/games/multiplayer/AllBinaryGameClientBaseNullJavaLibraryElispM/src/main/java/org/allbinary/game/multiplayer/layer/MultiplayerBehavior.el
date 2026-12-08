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
;;;; package org.allbinary.game.multiplayer.layer

(defclass MultiplayerBehavior (JObject)
  ())

(defvar MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR :jnone)
(defun MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR ()
  (when (eq MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR :jnone) (setq MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR nil) (setq MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR (MultiplayerBehavior.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR)
(defun MultiplayerBehavior.jset_NULL_MULTIPLAYER_BEHAVIOR (value) (setq MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR value))
(gv-define-simple-setter MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR MultiplayerBehavior.jset_NULL_MULTIPLAYER_BEHAVIOR)

    
(defun MultiplayerBehavior.jnew_1 (l_username)
  (let ((this (make-instance 'MultiplayerBehavior)))
    (MultiplayerBehavior.jinit_1 this l_username)
    this))

(defun MultiplayerBehavior.jinit_1 (this l_username)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_startTick_0) (cl-defgeneric jm_startTick_0 (this)))
(cl-defmethod jm_startTick_0 ((this MultiplayerBehavior))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_endTick_0) (cl-defgeneric jm_endTick_0 (this)))
(cl-defmethod jm_endTick_0 ((this MultiplayerBehavior))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getApproximateElapsed_0) (cl-defgeneric jm_getApproximateElapsed_0 (this)))
(cl-defmethod jm_getApproximateElapsed_0 ((this MultiplayerBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "MultiplayerBehavior" "org.allbinary.game.multiplayer.layer")

