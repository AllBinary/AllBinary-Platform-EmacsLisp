;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.midlet

(defclass GameMidletStateFactory (JObject)
  ((f_logUtil :initform nil)
   (f_currentGameState :initform nil)))

(defvar GameMidletStateFactory.jcell_INSTANCE :jnone)
(defun GameMidletStateFactory.jstatic_INSTANCE ()
  (when (eq GameMidletStateFactory.jcell_INSTANCE :jnone) (setq GameMidletStateFactory.jcell_INSTANCE nil) (setq GameMidletStateFactory.jcell_INSTANCE (GameMidletStateFactory.jnew_0)))
  GameMidletStateFactory.jcell_INSTANCE)
(defun GameMidletStateFactory.jset_INSTANCE (value) (setq GameMidletStateFactory.jcell_INSTANCE value))
(gv-define-simple-setter GameMidletStateFactory.jstatic_INSTANCE GameMidletStateFactory.jset_INSTANCE)

    
(defun GameMidletStateFactory.jnew_0 ()
  (let ((this (make-instance 'GameMidletStateFactory)))
    (GameMidletStateFactory.jinit_0 this)
    this))

(defun GameMidletStateFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_currentGameState) (slot-value (GameStateFactory.jm_getInstance_0) 'f_NO_GAME_STATE))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameMidletStateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameMidletStateFactory.jstatic_INSTANCE)))))

    
(unless (fboundp 'jm_getCurrentGameState_0) (cl-defgeneric jm_getCurrentGameState_0 (this)))
(cl-defmethod jm_getCurrentGameState_0 ((this GameMidletStateFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentGameState)))))

    
(unless (fboundp 'jm_setCurrentGameState_1) (cl-defgeneric jm_setCurrentGameState_1 (this p1)))
(cl-defmethod jm_setCurrentGameState_1 ((this GameMidletStateFactory) l_currentGameState)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_CURRENT)) " GameState: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_currentGameState))) this "setCurrentGameState")
        (setf (JR.lexicalField this 'f_currentGameState) l_currentGameState))))


(JR.classPackage "GameMidletStateFactory" "org.allbinary.game.midlet")

