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
;;;; package org.allbinary.logic.communication.smtp

(defclass EmailsNotUsed (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_emailInfoVector :initform nil)))

(JR.registerInterfaces (quote EmailsNotUsed) (quote (DomNodeInterface )))

    
(defun EmailsNotUsed.jnew_0 ()
  (let ((this (make-instance 'EmailsNotUsed)))
    (EmailsNotUsed.jinit_0 this)
    this))

(defun EmailsNotUsed.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailInfoVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this EmailsNotUsed) l_document)
  (let (l_node l_size l_email l_emailNode l_index l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toXmlNode")))
            (setf l_node (jm_createElement_1 l_document (EmailData.jstatic_NAME)))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_emailInfoVector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_email (jm_get_1 (JR.lexicalField this 'f_emailInfoVector) l_index))
                (setf l_emailNode (jm_toXmlNode_1 l_email l_document))
                (if (not (null l_emailNode))
                    (progn
                    (jm_appendChild_1 l_node l_emailNode))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this "toXmlNode()")))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlNode()" l_e)))
            (setf l_error "Error Processing Order.  Please contact us if error persists.<p/>")
            (cl-return-from jreturn (BasicErrorNodeUtil.jm_get_2 l_document l_error)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "EmailsNotUsed" "DomNodeInterface")


(JR.classPackage "EmailsNotUsed" "org.allbinary.logic.communication.smtp")

