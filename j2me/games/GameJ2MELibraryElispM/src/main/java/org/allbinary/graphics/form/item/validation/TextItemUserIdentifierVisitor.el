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
;;;; package org.allbinary.graphics.form.item.validation

(defclass TextItemUserIdentifierVisitor (Visitor)
  ((f_logUtil :initform nil)))

    
(defun TextItemUserIdentifierVisitor.jnew_0 ()
  (let ((this (make-instance 'TextItemUserIdentifierVisitor)))
    (TextItemUserIdentifierVisitor.jinit_0 this)
    this))

(defun TextItemUserIdentifierVisitor.jinit_0 (this)
  (JR.superInit "Visitor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this TextItemUserIdentifierVisitor) l_anyType)
  (let (l_value l_charValue l_stringValidationUtil l_commonStrings)
    (cl-block jreturn
        (setf l_value l_anyType)
        (if (< (length l_value) 2)
            (progn
            (setf l_charValue (JR.charAt l_value 0))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (jm_isNumber_1 l_stringValidationUtil l_value)
                (progn
                (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))
                (if (jm_isLetter_1 this l_charValue)
                (progn
                (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))
                (progn
                (condition-case jcaught (progn
                    (jm_fireError_1 (TextNotificationUtil.jm_getInstance_0) "Only Letters & Numbers Allowed")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_VISIT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
                (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE))))))
            (progn
            (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))))

    
(unless (fboundp 'jm_isLetter_1) (cl-defgeneric jm_isLetter_1 (this p1)))
(cl-defmethod jm_isLetter_1 ((this TextItemUserIdentifierVisitor) l_charValue)
  (let (l_value)
    (cl-block jreturn
        (setf l_value (JR.i32 l_charValue))
        (cl-return-from jreturn (or (and (> l_value 64) (< l_value 91)) (and (> l_value 96) (< l_value 123)))))))
(JR.inheritStatics "TextItemUserIdentifierVisitor" "Visitor")


(JR.classPackage "TextItemUserIdentifierVisitor" "org.allbinary.graphics.form.item.validation")

