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
;;;; package org.allbinary.image

(defclass ImageTool (JObject)
  ((f_logUtil :initform nil)))

    
(defun ImageTool.jnew_0 ()
  (let ((this (make-instance 'ImageTool)))
    (ImageTool.jinit_0 this)
    this))

(defun ImageTool.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ImageTool.jm_main_1 (l_args)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (EventQueue.jm_invokeLater_1 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_ImageTool_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((this janonSelf))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (condition-case jcaught (progn
                    (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_RUN))
                    (jm_setVisible_1 (ImageToolJFrame.jnew_0) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))


(JR.classPackage "ImageTool" "org.allbinary.image")

(defclass JAnonymous_org_allbinary_image_ImageTool_1 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_ImageTool_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

