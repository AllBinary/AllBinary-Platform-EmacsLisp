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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass BasicProfileActionScriptInput (BasicProfileActionScriptProcessor)
  ((f_logUtil :initform nil)
   (f_inputRobotInterface :initform nil)
   (f_time :initform 0)))

(JR.registerInterfaces (quote BasicProfileActionScriptInput) (quote (ProfileActionScriptInputInterface )))

    
(defun BasicProfileActionScriptInput.jnew_2 (l_label l_node)
  (let ((this (make-instance 'BasicProfileActionScriptInput)))
    (BasicProfileActionScriptInput.jinit_2 this l_label l_node)
    this))

(defun BasicProfileActionScriptInput.jinit_2 (this l_label l_node)
  (let (l_actionNode l_inputTypeString l_timeNode l_delayString)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptProcessor" 2 this l_label l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) l_label) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionScriptInputData.jstatic_TYPE) (jm_getChildNodes_0 l_node)))
        (setf l_inputTypeString (DomNodeHelper.jm_getTextNodeValue_1 l_actionNode))
        (setf l_timeNode (DomSearchHelper.jm_getNodeNoThrow_2 (GenericProfileActionScriptInputData.jstatic_DELAY) (jm_getChildNodes_0 l_node)))
        (if (not (null l_timeNode))
            (progn
            (setf l_delayString (DomNodeHelper.jm_getTextNodeValue_1 l_timeNode))
            (jm_setTime_1 this (jm_intValue_0 l_delayString)))
            (progn
            (jm_setTime_1 this 0)))
        (jm_setInputRobotInterface_1 this (jm_get_1 (InputRobotFactory.jm_getInstance_0) l_inputTypeString))))
  this)

    
(defun BasicProfileActionScriptInput.jnew_1 (l_label)
  (let ((this (make-instance 'BasicProfileActionScriptInput)))
    (BasicProfileActionScriptInput.jinit_1 this l_label)
    this))

(defun BasicProfileActionScriptInput.jinit_1 (this l_label)
  (let (l_inputRobotFactory l_hashtable l_set l_iterator)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptProcessor" 1 this l_label)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) l_label) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_inputRobotFactory (InputRobotFactory.jm_getInstance_0))
        (setf l_hashtable (jm_get_0 l_inputRobotFactory))
        (setf l_set (jm_keySet_0 l_hashtable))
        (setf l_iterator (jm_iterator_0 l_set))
        (jm_setInputRobotInterface_1 this (jm_get_1 l_inputRobotFactory (jm_next_0 l_iterator)))
        (jm_setTime_1 this 0)))
  this)

    
(unless (fboundp 'jm_getTime_0) (cl-defgeneric jm_getTime_0 (this)))
(cl-defmethod jm_getTime_0 ((this BasicProfileActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_time)))))

    
(unless (fboundp 'jm_setTime_1) (cl-defgeneric jm_setTime_1 (this p1)))
(cl-defmethod jm_setTime_1 ((this BasicProfileActionScriptInput) l_time)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_time) l_time))))

    
(unless (fboundp 'jm_BasicProfileActionScriptInput_toHashMap_0) (cl-defgeneric jm_BasicProfileActionScriptInput_toHashMap_0 (this)))
(cl-defmethod jm_BasicProfileActionScriptInput_toHashMap_0 ((this BasicProfileActionScriptInput))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (GenericProfileActionScriptInputData.jstatic_TYPE) (jm_getName_0 (jm_getInputRobotInterface_0 this)))
        (jm_put_2 l_hashMap (GenericProfileActionScriptInputData.jstatic_DELAY) (JR.str (jm_getTime_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicProfileActionScriptInput) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (GenericProfileActionScriptInputData.jstatic_NAME) (jm_BasicProfileActionScriptInput_toHashMap_0 this)))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_setInputRobotInterface_1) (cl-defgeneric jm_setInputRobotInterface_1 (this p1)))
(cl-defmethod jm_setInputRobotInterface_1 ((this BasicProfileActionScriptInput) l_inputRobotInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputRobotInterface) l_inputRobotInterface))))

    
(unless (fboundp 'jm_getInputRobotInterface_0) (cl-defgeneric jm_getInputRobotInterface_0 (this)))
(cl-defmethod jm_getInputRobotInterface_0 ((this BasicProfileActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputRobotInterface)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicProfileActionScriptInput))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote BasicProfileActionScriptProcessor) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer " Input Type: ")
        (if (not (null (jm_getInputRobotInterface_0 this)))
            (progn
            (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getInputRobotInterface_0 this))))
            (progn
            (jm_append_1 l_stringBuffer (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
        (jm_append_1 l_stringBuffer " Time: ")
        (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_getTime_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BasicProfileActionScriptInput" "BasicProfileActionScriptProcessor")
(JR.inheritStatics "BasicProfileActionScriptInput" "ProfileActionScriptInputInterface")


(JR.classPackage "BasicProfileActionScriptInput" "org.allbinary.input.automation.actions.script.condition.processors.input")

