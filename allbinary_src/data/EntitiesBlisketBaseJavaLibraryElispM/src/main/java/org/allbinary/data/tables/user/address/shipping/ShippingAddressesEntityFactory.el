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
;;;; package org.allbinary.data.tables.user.address.shipping

(defclass ShippingAddressesEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar ShippingAddressesEntityFactory.jcell_instance :jnone)
(defun ShippingAddressesEntityFactory.jstatic_instance ()
  (when (eq ShippingAddressesEntityFactory.jcell_instance :jnone) (setq ShippingAddressesEntityFactory.jcell_instance nil) (setq ShippingAddressesEntityFactory.jcell_instance (ShippingAddressesEntityFactory.jnew_0)))
  ShippingAddressesEntityFactory.jcell_instance)
(defun ShippingAddressesEntityFactory.jset_instance (value) (setq ShippingAddressesEntityFactory.jcell_instance value))
(gv-define-simple-setter ShippingAddressesEntityFactory.jstatic_instance ShippingAddressesEntityFactory.jset_instance)

    
(defun ShippingAddressesEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ShippingAddressesEntityFactory.jstatic_instance)))))

    
(defun ShippingAddressesEntityFactory.jnew_0 ()
  (let ((this (make-instance 'ShippingAddressesEntityFactory)))
    (ShippingAddressesEntityFactory.jinit_0 this)
    this))

(defun ShippingAddressesEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ShippingAddressesEntityFactory) l_userName)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (ShippingAddressesEntity.jnew_1 l_userName))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getShippingAddressesEntityInstance()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "ShippingAddressesEntityFactory" "org.allbinary.data.tables.user.address.shipping")

