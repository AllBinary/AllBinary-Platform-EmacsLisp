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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass ColorAtActionScriptConditionInterface (JObject)
  ())

(defun ColorAtActionScriptConditionInterface.jnew_0 ()
  (let ((this (make-instance 'ColorAtActionScriptConditionInterface)))
    (ColorAtActionScriptConditionInterface.jinit_0 this)
    this))

(defun ColorAtActionScriptConditionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this ColorAtActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPoint")))

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this ColorAtActionScriptConditionInterface) l_point)
  (JR.throw (JR.newException "AbstractMethodError" "setPoint")))

    
(unless (fboundp 'jm_getColorRangeInterface_0) (cl-defgeneric jm_getColorRangeInterface_0 (this)))
(cl-defmethod jm_getColorRangeInterface_0 ((this ColorAtActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getColorRangeInterface")))

    
(unless (fboundp 'jm_setColorRangeInterface_1) (cl-defgeneric jm_setColorRangeInterface_1 (this p1)))
(cl-defmethod jm_setColorRangeInterface_1 ((this ColorAtActionScriptConditionInterface) l_colorRangeInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setColorRangeInterface")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this ColorAtActionScriptConditionInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))


(JR.classPackage "ColorAtActionScriptConditionInterface" "org.allbinary.input.automation.actions.script.condition")

