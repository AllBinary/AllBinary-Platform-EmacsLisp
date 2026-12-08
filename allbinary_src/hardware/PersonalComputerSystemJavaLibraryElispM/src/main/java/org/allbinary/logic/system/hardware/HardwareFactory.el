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
  ())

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
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun HardwareFactory.jm_getInstance_1 (l_os)
  (let (l_operatingSystems)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (if (eq (jm_compareTo_1 (jm_getName_0 l_os) (slot-value l_operatingSystems 'f_LINUX)) 0)
                (progn
                (cl-return-from jreturn (LinuxHardware.jnew_0)))
                (if (>= (jm_indexOf_1 (jm_getName_0 l_os) (slot-value l_operatingSystems 'f_WINDOWS)) 0)
                (progn
                (cl-return-from jreturn (WindowsHardware.jnew_0)))))
            (JR.throw (JR.newException "Exception" (JR.concat "No Hardware Imp for: " (jm_getName_0 l_os))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "HardwareFactory" "org.allbinary.logic.system.hardware")

