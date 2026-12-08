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
;;;; package org.allbinary.data.tables.advertisement.sales

(defclass AffiliateSalesEntityFactory (JObject)
  ())

(defvar AffiliateSalesEntityFactory.jcell_CLASSNAME :jnone)
(defun AffiliateSalesEntityFactory.jstatic_CLASSNAME ()
  (when (eq AffiliateSalesEntityFactory.jcell_CLASSNAME :jnone) (setq AffiliateSalesEntityFactory.jcell_CLASSNAME nil) (setq AffiliateSalesEntityFactory.jcell_CLASSNAME "org.allbinary.data.tables.AffiliatesSalesEntity"))
  AffiliateSalesEntityFactory.jcell_CLASSNAME)
(defun AffiliateSalesEntityFactory.jset_CLASSNAME (value) (setq AffiliateSalesEntityFactory.jcell_CLASSNAME value))
(gv-define-simple-setter AffiliateSalesEntityFactory.jstatic_CLASSNAME AffiliateSalesEntityFactory.jset_CLASSNAME)

    
(defun AffiliateSalesEntityFactory.jnew_0 ()
  (let ((this (make-instance 'AffiliateSalesEntityFactory)))
    (AffiliateSalesEntityFactory.jinit_0 this)
    this))

(defun AffiliateSalesEntityFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AffiliateSalesEntityFactory.jm_getInstance_0 ()
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (cl-return-from jreturn (AffiliateSalesEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "AffiliateEntityFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AffiliateSalesEntityFactory" "org.allbinary.data.tables.advertisement.sales")

