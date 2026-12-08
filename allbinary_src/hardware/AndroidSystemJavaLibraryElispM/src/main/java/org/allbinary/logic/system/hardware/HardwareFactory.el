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
;;;; package org.allbinary.logic.system.hardware

(defclass HardwareFactory (JObject)
  ((f_logUtil :initform nil)
   (f_tsUtil :initform nil)))

(defvar HardwareFactory.jcell_instance :jnone)
(defun HardwareFactory.jstatic_instance ()
  (when (eq HardwareFactory.jcell_instance :jnone) (setq HardwareFactory.jcell_instance nil) (setq HardwareFactory.jcell_instance (HardwareFactory.jnew_0)))
  HardwareFactory.jcell_instance)
(defun HardwareFactory.jset_instance (value) (setq HardwareFactory.jcell_instance value))
(gv-define-simple-setter HardwareFactory.jstatic_instance HardwareFactory.jset_instance)

    
(defun HardwareFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HardwareFactory.jstatic_instance)))))

    
(defun HardwareFactory.jnew_0 ()
  (let ((this (make-instance 'HardwareFactory)))
    (HardwareFactory.jinit_0 this)
    this))

(defun HardwareFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this HardwareFactory) l_os)
  (let (l_operatingSystems l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (jm_getName_0 l_os) (slot-value l_operatingSystems 'f_ANDROID)) 0)
                (progn
                (cl-return-from jreturn (AndroidHardware.jnew_0)))
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (jm_getName_0 l_os) (slot-value l_operatingSystems 'f_HARMONY)) 0)
                (progn
                (cl-return-from jreturn (AndroidHardware.jnew_0)))))
            (JR.throw (JR.newException "Exception" (JR.concat "No Hardware Imp for: " (jm_getName_0 l_os))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Ignoring Exception Returning NoHardware" this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (NoHardware.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "HardwareFactory" "org.allbinary.logic.system.hardware")

