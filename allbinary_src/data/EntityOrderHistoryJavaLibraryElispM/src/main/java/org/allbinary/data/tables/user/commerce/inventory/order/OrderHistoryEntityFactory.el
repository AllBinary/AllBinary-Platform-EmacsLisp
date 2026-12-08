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
;;;; package org.allbinary.data.tables.user.commerce.inventory.order

(defclass OrderHistoryEntityFactory (JObject)
  ())

    
(defun OrderHistoryEntityFactory.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryEntityFactory)))
    (OrderHistoryEntityFactory.jinit_0 this)
    this))

(defun OrderHistoryEntityFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun OrderHistoryEntityFactory.jm_getInstance_0 ()
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (cl-return-from jreturn (OrderHistoryEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "OrderHistoryEntityFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "OrderHistoryEntityFactory" "org.allbinary.data.tables.user.commerce.inventory.order")

