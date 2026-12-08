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
;;;; package org.allbinary.data.tables.category

(defclass CategoryEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar CategoryEntityFactory.jcell_instance :jnone)
(defun CategoryEntityFactory.jstatic_instance ()
  (when (eq CategoryEntityFactory.jcell_instance :jnone) (setq CategoryEntityFactory.jcell_instance nil) (setq CategoryEntityFactory.jcell_instance (CategoryEntityFactory.jnew_0)))
  CategoryEntityFactory.jcell_instance)
(defun CategoryEntityFactory.jset_instance (value) (setq CategoryEntityFactory.jcell_instance value))
(gv-define-simple-setter CategoryEntityFactory.jstatic_instance CategoryEntityFactory.jset_instance)

    
(defun CategoryEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CategoryEntityFactory.jstatic_instance)))))

    
(defun CategoryEntityFactory.jnew_0 ()
  (let ((this (make-instance 'CategoryEntityFactory)))
    (CategoryEntityFactory.jinit_0 this)
    this))

(defun CategoryEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCategoryEntityInstance_0) (cl-defgeneric jm_getCategoryEntityInstance_0 (this)))
(cl-defmethod jm_getCategoryEntityInstance_0 ((this CategoryEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (CategoryEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getCategoryEntityInstance()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "CategoryEntityFactory" "org.allbinary.data.tables.category")

