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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.options

(defclass XmlOptionItemsEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar XmlOptionItemsEntityFactory.jcell_instance :jnone)
(defun XmlOptionItemsEntityFactory.jstatic_instance ()
  (when (eq XmlOptionItemsEntityFactory.jcell_instance :jnone) (setq XmlOptionItemsEntityFactory.jcell_instance nil) (setq XmlOptionItemsEntityFactory.jcell_instance (XmlOptionItemsEntityFactory.jnew_0)))
  XmlOptionItemsEntityFactory.jcell_instance)
(defun XmlOptionItemsEntityFactory.jset_instance (value) (setq XmlOptionItemsEntityFactory.jcell_instance value))
(gv-define-simple-setter XmlOptionItemsEntityFactory.jstatic_instance XmlOptionItemsEntityFactory.jset_instance)

    
(defun XmlOptionItemsEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (XmlOptionItemsEntityFactory.jstatic_instance)))))

    
(defun XmlOptionItemsEntityFactory.jnew_0 ()
  (let ((this (make-instance 'XmlOptionItemsEntityFactory)))
    (XmlOptionItemsEntityFactory.jinit_0 this)
    this))

(defun XmlOptionItemsEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getXmlOptionItemsEntityInstance_0) (cl-defgeneric jm_getXmlOptionItemsEntityInstance_0 (this)))
(cl-defmethod jm_getXmlOptionItemsEntityInstance_0 ((this XmlOptionItemsEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (XmlOptionItemsEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "XmlOptionItemsEntityFactory" "org.allbinary.data.tables.user.commerce.inventory.item.options")

