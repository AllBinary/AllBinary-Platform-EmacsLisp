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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.permissions

(defclass PermissionItemsEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar PermissionItemsEntityFactory.jcell_instance :jnone)
(defun PermissionItemsEntityFactory.jstatic_instance ()
  (when (eq PermissionItemsEntityFactory.jcell_instance :jnone) (setq PermissionItemsEntityFactory.jcell_instance nil) (setq PermissionItemsEntityFactory.jcell_instance (PermissionItemsEntityFactory.jnew_0)))
  PermissionItemsEntityFactory.jcell_instance)
(defun PermissionItemsEntityFactory.jset_instance (value) (setq PermissionItemsEntityFactory.jcell_instance value))
(gv-define-simple-setter PermissionItemsEntityFactory.jstatic_instance PermissionItemsEntityFactory.jset_instance)

    
(defun PermissionItemsEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PermissionItemsEntityFactory.jstatic_instance)))))

    
(defun PermissionItemsEntityFactory.jnew_0 ()
  (let ((this (make-instance 'PermissionItemsEntityFactory)))
    (PermissionItemsEntityFactory.jinit_0 this)
    this))

(defun PermissionItemsEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PermissionItemsEntityFactory.jm_getPermissionItemsEntityInstance_0 ()
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (cl-return-from jreturn (PermissionItemsEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "PermissionItemsEntityFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PermissionItemsEntityFactory" "org.allbinary.data.tables.user.commerce.inventory.item.permissions")

