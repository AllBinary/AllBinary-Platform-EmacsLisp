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
;;;; package org.allbinary.logic.communication.log.config

(defclass LoggingInitInfo (JObject)
  ())

(defvar LoggingInitInfo.jcell_logConfigInfoList :jnone)
(defun LoggingInitInfo.jstatic_logConfigInfoList ()
  (when (eq LoggingInitInfo.jcell_logConfigInfoList :jnone) (setq LoggingInitInfo.jcell_logConfigInfoList nil) (setq LoggingInitInfo.jcell_logConfigInfoList nil))
  LoggingInitInfo.jcell_logConfigInfoList)
(defun LoggingInitInfo.jset_logConfigInfoList (value) (setq LoggingInitInfo.jcell_logConfigInfoList value))
(gv-define-simple-setter LoggingInitInfo.jstatic_logConfigInfoList LoggingInitInfo.jset_logConfigInfoList)

(defvar LoggingInitInfo.jcell_hasRead :jnone)
(defun LoggingInitInfo.jstatic_hasRead ()
  (when (eq LoggingInitInfo.jcell_hasRead :jnone) (setq LoggingInitInfo.jcell_hasRead nil) (setq LoggingInitInfo.jcell_hasRead nil))
  LoggingInitInfo.jcell_hasRead)
(defun LoggingInitInfo.jset_hasRead (value) (setq LoggingInitInfo.jcell_hasRead value))
(gv-define-simple-setter LoggingInitInfo.jstatic_hasRead LoggingInitInfo.jset_hasRead)

    
(defun LoggingInitInfo.jnew_0 ()
  (let ((this (make-instance 'LoggingInitInfo)))
    (LoggingInitInfo.jinit_0 this)
    this))

(defun LoggingInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LoggingInitInfo.jm_write_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (LoggingInitInfo.jstatic_hasRead) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_read_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            nil) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_setHasRead_1 (l_value)
  (let ()
    (cl-block jreturn
        (setf (LoggingInitInfo.jstatic_hasRead) l_value))))

    
(defun LoggingInitInfo.jm_updateIfNeeded_0 ()
  (let ()
    (cl-block jreturn
        (if (not (LoggingInitInfo.jstatic_hasRead))
            (progn
            (LoggingInitInfo.jm_read_0)
            (setf (LoggingInitInfo.jstatic_hasRead) t)
            (if (null (LoggingInitInfo.jstatic_logConfigInfoList))
                (progn
                (JR.throw (JR.newException "Exception" "Read Failed")))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this LoggingInitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_set_1 (l_logConfigInfoList)
  (let ()
    (cl-block jreturn
        (setf (LoggingInitInfo.jstatic_logConfigInfoList) l_logConfigInfoList))))

    
(defun LoggingInitInfo.jm_get_0 ()
  (let ()
    (cl-block jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (cl-return-from jreturn (LoggingInitInfo.jstatic_logConfigInfoList)))))

    
(defun LoggingInitInfo.jm_getTypeList_0 ()
  (let (l_allLogTypeVector l_size l_logConfigInfo l_logTypeVector l_index)
    (cl-block jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (setf l_allLogTypeVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (LoggingInitInfo.jstatic_logConfigInfoList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_logConfigInfo (aref (slot-value (LoggingInitInfo.jstatic_logConfigInfoList) 'f_objectArray) l_index))
            (setf l_logTypeVector (jm_getTypeVector_0 l_logConfigInfo))
            (if (jm_isEnabled_0 l_logConfigInfo)
                (progn
                (jm_addAllList_1 l_allLogTypeVector l_logTypeVector))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_allLogTypeVector))))

    
(unless (fboundp 'jm_getNumberOfLogConfigs_0) (cl-defgeneric jm_getNumberOfLogConfigs_0 (this)))
(cl-defmethod jm_getNumberOfLogConfigs_0 ((this LoggingInitInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (LoggingInitInfo.jstatic_logConfigInfoList))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LoggingInitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LoggingInitInfo" "org.allbinary.logic.communication.log.config")

