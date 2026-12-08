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

(defclass InGameOptionsFormFactory (JObject)
  ((f_logUtil :initform nil)
   (f_SINGLETON :initform nil)))

(defvar InGameOptionsFormFactory.jcell_instance :jnone)
(defun InGameOptionsFormFactory.jstatic_instance ()
  (when (eq InGameOptionsFormFactory.jcell_instance :jnone) (setq InGameOptionsFormFactory.jcell_instance nil) (setq InGameOptionsFormFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  InGameOptionsFormFactory.jcell_instance)
(defun InGameOptionsFormFactory.jset_instance (value) (setq InGameOptionsFormFactory.jcell_instance value))
(gv-define-simple-setter InGameOptionsFormFactory.jstatic_instance InGameOptionsFormFactory.jset_instance)

(defun InGameOptionsFormFactory.jnew_0 ()
  (let ((this (make-instance 'InGameOptionsFormFactory)))
    (InGameOptionsFormFactory.jinit_0 this)
    this))

(defun InGameOptionsFormFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SINGLETON) (CommandForm.jm_getNullCommandForm_0))
  this)

    
(defun InGameOptionsFormFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (InGameOptionsFormFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (InGameOptionsFormFactory.jstatic_instance) (InGameOptionsFormFactory.jnew_0))))
        (cl-return-from jreturn (InGameOptionsFormFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_init_5) (cl-defgeneric jm_init_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_init_5 ((this InGameOptionsFormFactory) l_commandListener l_initInterface l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_SINGLETON) (CommandForm.jm_getNullCommandForm_0))
                (progn
                (jm_init_0 l_initInterface)
                (setf (JR.lexicalField this 'f_SINGLETON) (InGameOptionsForm.jnew_4 l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this InGameOptionsFormFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_SINGLETON)))))


(JR.classPackage "InGameOptionsFormFactory" "org.allbinary.game.configuration")

