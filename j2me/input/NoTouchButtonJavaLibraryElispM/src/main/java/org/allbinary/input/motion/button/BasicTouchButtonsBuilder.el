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
;;;; package org.allbinary.input.motion.button

(defclass BasicTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defvar BasicTouchButtonsBuilder.jcell_SINGLETON :jnone)
(defun BasicTouchButtonsBuilder.jstatic_SINGLETON ()
  (when (eq BasicTouchButtonsBuilder.jcell_SINGLETON :jnone) (setq BasicTouchButtonsBuilder.jcell_SINGLETON nil) (setq BasicTouchButtonsBuilder.jcell_SINGLETON (BasicTouchButtonsBuilder.jnew_0)))
  BasicTouchButtonsBuilder.jcell_SINGLETON)
(defun BasicTouchButtonsBuilder.jset_SINGLETON (value) (setq BasicTouchButtonsBuilder.jcell_SINGLETON value))
(gv-define-simple-setter BasicTouchButtonsBuilder.jstatic_SINGLETON BasicTouchButtonsBuilder.jset_SINGLETON)

(defun BasicTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'BasicTouchButtonsBuilder)))
    (BasicTouchButtonsBuilder.jinit_0 this)
    this))

(defun BasicTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun BasicTouchButtonsBuilder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicTouchButtonsBuilder.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BasicTouchButtonsBuilder))
  (let (l_list)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_LIST))
            (setf l_list (BasicArrayListD.jnew_0))
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_LIST) l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "BasicTouchButtonsBuilder" "org.allbinary.input.motion.button")

