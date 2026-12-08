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
;;;; package org.allbinary.data.tables.log

(defclass LogTableEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar LogTableEntityFactory.jcell_instance :jnone)
(defun LogTableEntityFactory.jstatic_instance ()
  (when (eq LogTableEntityFactory.jcell_instance :jnone) (setq LogTableEntityFactory.jcell_instance nil) (setq LogTableEntityFactory.jcell_instance (LogTableEntityFactory.jnew_0)))
  LogTableEntityFactory.jcell_instance)
(defun LogTableEntityFactory.jset_instance (value) (setq LogTableEntityFactory.jcell_instance value))
(gv-define-simple-setter LogTableEntityFactory.jstatic_instance LogTableEntityFactory.jset_instance)

    
(defun LogTableEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogTableEntityFactory.jstatic_instance)))))

    
(defun LogTableEntityFactory.jnew_0 ()
  (let ((this (make-instance 'LogTableEntityFactory)))
    (LogTableEntityFactory.jinit_0 this)
    this))

(defun LogTableEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLogTableEntityInstance_0) (cl-defgeneric jm_getLogTableEntityInstance_0 (this)))
(cl-defmethod jm_getLogTableEntityInstance_0 ((this LogTableEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (LogTableEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LogTableEntityFactory" "org.allbinary.data.tables.log")

