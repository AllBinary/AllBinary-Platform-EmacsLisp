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

(defclass AlwaysActionScriptCondition (BasicProfileActionScriptCondition)
  ((f_logUtil :initform nil)
   (f_alwaysActionScriptConditionJPanel :initform nil)
   (f_isOn :initform nil)))

(JR.registerInterfaces (quote AlwaysActionScriptCondition) (quote (AlwaysActionScriptConditionInterface )))

(defvar AlwaysActionScriptCondition.jcell_NAME :jnone)
(defun AlwaysActionScriptCondition.jstatic_NAME ()
  (when (eq AlwaysActionScriptCondition.jcell_NAME :jnone) (setq AlwaysActionScriptCondition.jcell_NAME nil) (setq AlwaysActionScriptCondition.jcell_NAME "Always On/Off"))
  AlwaysActionScriptCondition.jcell_NAME)
(defun AlwaysActionScriptCondition.jset_NAME (value) (setq AlwaysActionScriptCondition.jcell_NAME value))
(gv-define-simple-setter AlwaysActionScriptCondition.jstatic_NAME AlwaysActionScriptCondition.jset_NAME)

    
(defun AlwaysActionScriptCondition.jnew_1 (l_node)
  (let ((this (make-instance 'AlwaysActionScriptCondition)))
    (AlwaysActionScriptCondition.jinit_1 this l_node)
    this))

(defun AlwaysActionScriptCondition.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_childNode l_booleanString l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 2 this (AlwaysActionScriptCondition.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (AlwaysActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (AlwaysActionScriptConditionData.jstatic_IS_ON)) 0)
                    (progn
                    (setf l_booleanString (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setIsOn_1 this (jm_booleanValue_0 l_booleanString)))
                    (progn
                    (JR.throw (JR.newException "Exception" "Action Script Condition Unknown Node")))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Action Script Condition Node Null"))))
        (jm_init_0 this)))
  this)

    
(defun AlwaysActionScriptCondition.jnew_0 ()
  (let ((this (make-instance 'AlwaysActionScriptCondition)))
    (AlwaysActionScriptCondition.jinit_0 this)
    this))

(defun AlwaysActionScriptCondition.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 1 this (AlwaysActionScriptCondition.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AlwaysActionScriptCondition))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_alwaysActionScriptConditionJPanel) (AlwaysActionScriptConditionJPanel.jnew_1 this)))))

    
(unless (fboundp 'jm_isIsOn_0) (cl-defgeneric jm_isIsOn_0 (this)))
(cl-defmethod jm_isIsOn_0 ((this AlwaysActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isOn)))))

    
(unless (fboundp 'jm_setIsOn_1) (cl-defgeneric jm_setIsOn_1 (this p1)))
(cl-defmethod jm_setIsOn_1 ((this AlwaysActionScriptCondition) l_isOn)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isOn) l_isOn))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this AlwaysActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getAlwaysActionJDialog_0 (JR.lexicalField this 'f_alwaysActionScriptConditionJPanel)) t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this AlwaysActionScriptCondition))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (AlwaysActionScriptConditionData.jstatic_IS_ON) (JR.boolean (jm_isIsOn_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this AlwaysActionScriptCondition) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_toXmlNode_1) this l_document))
        (jm_appendChild_1 l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (AlwaysActionScriptConditionData.jstatic_NAME) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_shouldProcess_1) (cl-defgeneric jm_shouldProcess_1 (this p1)))
(cl-defmethod jm_shouldProcess_1 ((this AlwaysActionScriptCondition) l_frame)
  (if (or (and l_frame (with-no-warnings (cl-next-method-p)) (cl-find-class 'Long) (not (JR.instanceOf l_frame 'Long)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isIsOn_0 this)
            (progn
            (cl-return-from jreturn (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_shouldProcess_1) this l_frame))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this AlwaysActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Is On: " (JR.boolean (jm_isIsOn_0 this))) this "log"))))
(JR.inheritStatics "AlwaysActionScriptCondition" "BasicProfileActionScriptCondition")
(JR.inheritStatics "AlwaysActionScriptCondition" "AlwaysActionScriptConditionInterface")


(JR.classPackage "AlwaysActionScriptCondition" "org.allbinary.input.automation.actions.script.condition")

