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

(defclass GameLimitedCommandTextItemArrayFactory (JObject)
  ((f_commandTextItemArrayFactory :initform nil)))

(defvar GameLimitedCommandTextItemArrayFactory.jcell_instance :jnone)
(defun GameLimitedCommandTextItemArrayFactory.jstatic_instance ()
  (when (eq GameLimitedCommandTextItemArrayFactory.jcell_instance :jnone) (setq GameLimitedCommandTextItemArrayFactory.jcell_instance nil) (setq GameLimitedCommandTextItemArrayFactory.jcell_instance (GameLimitedCommandTextItemArrayFactory.jnew_0)))
  GameLimitedCommandTextItemArrayFactory.jcell_instance)
(defun GameLimitedCommandTextItemArrayFactory.jset_instance (value) (setq GameLimitedCommandTextItemArrayFactory.jcell_instance value))
(gv-define-simple-setter GameLimitedCommandTextItemArrayFactory.jstatic_instance GameLimitedCommandTextItemArrayFactory.jset_instance)

(defun GameLimitedCommandTextItemArrayFactory.jnew_0 ()
  (let ((this (make-instance 'GameLimitedCommandTextItemArrayFactory)))
    (GameLimitedCommandTextItemArrayFactory.jinit_0 this)
    this))

(defun GameLimitedCommandTextItemArrayFactory.jinit_0 (this)
    (setf (slot-value this 'f_commandTextItemArrayFactory) (CommandTextItemArrayFactory.jnew_1 (LimitCommandsVisitor.jnew_0)))
  this)

    
(defun GameLimitedCommandTextItemArrayFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameLimitedCommandTextItemArrayFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getCommandTextItemArrayFactory_0) (cl-defgeneric jm_getCommandTextItemArrayFactory_0 (this)))
(cl-defmethod jm_getCommandTextItemArrayFactory_0 ((this GameLimitedCommandTextItemArrayFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_commandTextItemArrayFactory)))))


(JR.classPackage "GameLimitedCommandTextItemArrayFactory" "org.allbinary.game.displayable.canvas")

