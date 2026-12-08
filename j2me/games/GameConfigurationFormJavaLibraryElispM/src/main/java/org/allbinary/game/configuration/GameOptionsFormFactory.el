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
;;;; package org.allbinary.game.configuration

(defclass GameOptionsFormFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar GameOptionsFormFactory.jcell_instance :jnone)
(defun GameOptionsFormFactory.jstatic_instance ()
  (when (eq GameOptionsFormFactory.jcell_instance :jnone) (setq GameOptionsFormFactory.jcell_instance nil) (setq GameOptionsFormFactory.jcell_instance (GameOptionsFormFactory.jnew_0)))
  GameOptionsFormFactory.jcell_instance)
(defun GameOptionsFormFactory.jset_instance (value) (setq GameOptionsFormFactory.jcell_instance value))
(gv-define-simple-setter GameOptionsFormFactory.jstatic_instance GameOptionsFormFactory.jset_instance)

    
(defun GameOptionsFormFactory.jnew_0 ()
  (let ((this (make-instance 'GameOptionsFormFactory)))
    (GameOptionsFormFactory.jinit_0 this)
    this))

(defun GameOptionsFormFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GameOptionsFormFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameOptionsFormFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_init_4) (cl-defgeneric jm_init_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_init_4 ((this GameOptionsFormFactory) l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (GameOptionsForm.jnew_4 l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_INIT) l_e)
            (cl-return-from jreturn (CommandForm.jm_getNullCommandForm_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "GameOptionsFormFactory" "org.allbinary.game.configuration")

