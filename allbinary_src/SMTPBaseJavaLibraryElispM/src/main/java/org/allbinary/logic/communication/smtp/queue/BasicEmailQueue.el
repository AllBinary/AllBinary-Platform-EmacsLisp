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
;;;; package org.allbinary.logic.communication.smtp.queue

(defclass BasicEmailQueue (BasicQueue)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote BasicEmailQueue) (quote (EmailQueueInterface )))

(defvar BasicEmailQueue.jcell_instance :jnone)
(defun BasicEmailQueue.jstatic_instance ()
  (when (eq BasicEmailQueue.jcell_instance :jnone) (setq BasicEmailQueue.jcell_instance nil) (setq BasicEmailQueue.jcell_instance (BasicEmailQueue.jnew_0)))
  BasicEmailQueue.jcell_instance)
(defun BasicEmailQueue.jset_instance (value) (setq BasicEmailQueue.jcell_instance value))
(gv-define-simple-setter BasicEmailQueue.jstatic_instance BasicEmailQueue.jset_instance)

(defvar BasicEmailQueue.jcell_basicEmailQueue :jnone)
(defun BasicEmailQueue.jstatic_basicEmailQueue ()
  (when (eq BasicEmailQueue.jcell_basicEmailQueue :jnone) (setq BasicEmailQueue.jcell_basicEmailQueue nil) (setq BasicEmailQueue.jcell_basicEmailQueue nil))
  BasicEmailQueue.jcell_basicEmailQueue)
(defun BasicEmailQueue.jset_basicEmailQueue (value) (setq BasicEmailQueue.jcell_basicEmailQueue value))
(gv-define-simple-setter BasicEmailQueue.jstatic_basicEmailQueue BasicEmailQueue.jset_basicEmailQueue)

    
(defun BasicEmailQueue.jnew_0 ()
  (let ((this (make-instance 'BasicEmailQueue)))
    (BasicEmailQueue.jinit_0 this)
    this))

(defun BasicEmailQueue.jinit_0 (this)
  (JR.superInit "BasicQueue" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BasicEmailQueue.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (null (BasicEmailQueue.jstatic_basicEmailQueue))
            (progn
            (setf (BasicEmailQueue.jstatic_basicEmailQueue) (BasicEmailQueue.jnew_0))))
        (cl-return-from jreturn (BasicEmailQueue.jstatic_basicEmailQueue)))))

    
(unless (fboundp 'jm_offer_1) (cl-defgeneric jm_offer_1 (this p1)))
(cl-defmethod jm_offer_1 ((this BasicEmailQueue) l_emailInterface)
  (let ()
    (cl-block jreturn
        (jm_offer_1 this l_emailInterface)
        (jm_post_1 this l_emailInterface)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BasicEmailQueue) l_emailInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 this l_emailInterface))))

    
(unless (fboundp 'jm_remove_0) (cl-defgeneric jm_remove_0 (this)))
(cl-defmethod jm_remove_0 ((this BasicEmailQueue))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_post_1) (cl-defgeneric jm_post_1 (this p1)))
(cl-defmethod jm_post_1 ((this BasicEmailQueue) l_emailInterface)
  (let ()
    (cl-block jreturn
        (if (jm_send_1 this l_emailInterface)
            (progn
            (jm_remove_1 this l_emailInterface)
            (jm_processAllUnsent_0 this))))))

    
(unless (fboundp 'jm_processAllUnsent_0) (cl-defgeneric jm_processAllUnsent_0 (this)))
(cl-defmethod jm_processAllUnsent_0 ((this BasicEmailQueue))
  (let (l_size l_emailInterface l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_queueVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_emailInterface (jm_get_1 (JR.lexicalField this 'f_queueVector) l_index))
            (if (jm_send_1 this l_emailInterface)
                (progn
                (jm_remove_1 this l_emailInterface)
                (jm_processAllUnsent_0 this))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_send_1) (cl-defgeneric jm_send_1 (this p1)))
(cl-defmethod jm_send_1 ((this BasicEmailQueue) l_emailInterface)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Sending: " (jm_log_0 l_emailInterface)) this "send")))
            (Transport.jm_send_1 (jm_getMimeMessage_0 l_emailInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Email Send Debug: " (jm_getDebugInfo_0 l_emailInterface)) this "send")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failed Email Send Debug: " (jm_getDebugInfo_0 l_emailInterface)) this "send" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicEmailQueue" "BasicQueue")
(JR.inheritStatics "BasicEmailQueue" "EmailQueueInterface")


(JR.classPackage "BasicEmailQueue" "org.allbinary.logic.communication.smtp.queue")

