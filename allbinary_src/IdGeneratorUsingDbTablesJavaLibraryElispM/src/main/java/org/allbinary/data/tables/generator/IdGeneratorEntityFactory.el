;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.data.tables.generator

(defclass IdGeneratorEntityFactory (JObject)
  ())

    
(defun IdGeneratorEntityFactory.jnew_0 ()
  (let ((this (make-instance 'IdGeneratorEntityFactory)))
    (IdGeneratorEntityFactory.jinit_0 this)
    this))

(defun IdGeneratorEntityFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun IdGeneratorEntityFactory.jm_getInstance_0 ()
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (IdGeneratorEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "ServerLicenseRequestEntityFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "IdGeneratorEntityFactory" "org.allbinary.data.tables.generator")

