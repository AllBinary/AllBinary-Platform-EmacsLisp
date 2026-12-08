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

(defclass LastKeyAIVisitor (Visitor)
  ((f_logUtil :initform nil)
   (f_TRUE :initform nil)))

    
(defun LastKeyAIVisitor.jnew_0 ()
  (let ((this (make-instance 'LastKeyAIVisitor)))
    (LastKeyAIVisitor.jinit_0 this)
    this))

(defun LastKeyAIVisitor.jinit_0 (this)
  (JR.superInit "Visitor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TRUE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LastKeyAIVisitor) l_anyType)
  (let (l_basicAI l_key l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basicAI l_anyType)
            (setf l_key (jm_getLastKey_0 l_basicAI))
            (if (/= l_key (JR.i32 (- 1)))
                (progn
                (jm_processKeyAI_1 l_basicAI l_key)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_VISIT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_TRUE)))))
(JR.inheritStatics "LastKeyAIVisitor" "Visitor")


(JR.classPackage "LastKeyAIVisitor" "org.allbinary.game.ag.ai")

