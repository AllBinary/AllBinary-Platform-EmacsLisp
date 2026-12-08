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
;;;; package org.allbinary.logic.communication.java.vm.stats

(defclass JvmStatisticsView (JvmStatisticsMapping)
  ())

(JR.registerInterfaces (quote JvmStatisticsView) (quote (DomNodeInterface )))

    
(defun JvmStatisticsView.jnew_0 ()
  (let ((this (make-instance 'JvmStatisticsView)))
    (JvmStatisticsView.jinit_0 this)
    this))

(defun JvmStatisticsView.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JvmStatisticsMapping" 0 this) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this JvmStatisticsView) l_document)
  (let (l_hashMap l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (JvmStatisticsData.jstatic_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "JvmStatisticsView" "JvmStatisticsMapping")
(JR.inheritStatics "JvmStatisticsView" "DomNodeInterface")


(JR.classPackage "JvmStatisticsView" "org.allbinary.logic.communication.java.vm.stats")

