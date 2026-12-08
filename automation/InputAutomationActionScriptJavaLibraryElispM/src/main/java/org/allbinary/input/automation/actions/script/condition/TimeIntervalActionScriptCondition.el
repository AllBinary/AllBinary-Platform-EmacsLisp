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

(defclass TimeIntervalActionScriptCondition (BasicProfileActionScriptCondition)
  ((f_logUtil :initform nil)
   (f_timeIntervalActionScriptConditionJPanel :initform nil)
   (f_timeHelper :initform nil)))

(JR.registerInterfaces (quote TimeIntervalActionScriptCondition) (quote (TimeIntervalActionScriptConditionInterface )))

(defvar TimeIntervalActionScriptCondition.jcell_NAME :jnone)
(defun TimeIntervalActionScriptCondition.jstatic_NAME ()
  (when (eq TimeIntervalActionScriptCondition.jcell_NAME :jnone) (setq TimeIntervalActionScriptCondition.jcell_NAME nil) (setq TimeIntervalActionScriptCondition.jcell_NAME "Time Interval"))
  TimeIntervalActionScriptCondition.jcell_NAME)
(defun TimeIntervalActionScriptCondition.jset_NAME (value) (setq TimeIntervalActionScriptCondition.jcell_NAME value))
(gv-define-simple-setter TimeIntervalActionScriptCondition.jstatic_NAME TimeIntervalActionScriptCondition.jset_NAME)

    
(defun TimeIntervalActionScriptCondition.jnew_1 (l_node)
  (let ((this (make-instance 'TimeIntervalActionScriptCondition)))
    (TimeIntervalActionScriptCondition.jinit_1 this l_node)
    this))

(defun TimeIntervalActionScriptCondition.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_childNode l_interval l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 2 this (TimeIntervalActionScriptCondition.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (TimeIntervalActionScriptConditionData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (TimeIntervalActionScriptConditionData.jstatic_TIME)) 0)
                    (progn
                    (setf l_interval (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setTimeDelayHelper_1 this (TimeDelayHelper.jnew_1 l_interval)))
                    (progn
                    (JR.throw (JR.newException "Exception" "Time Interval Action Script Condition Unknown Node")))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Time Interval Action Script Condition Node Null"))))
        (jm_init_0 this)))
  this)

    
(defun TimeIntervalActionScriptCondition.jnew_0 ()
  (let ((this (make-instance 'TimeIntervalActionScriptCondition)))
    (TimeIntervalActionScriptCondition.jinit_0 this)
    this))

(defun TimeIntervalActionScriptCondition.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptCondition" 1 this (TimeIntervalActionScriptCondition.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_setTimeDelayHelper_1 this (TimeDelayHelper.jnew_1 0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this TimeIntervalActionScriptCondition))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeIntervalActionScriptConditionJPanel) (TimeIntervalActionScriptConditionJPanel.jnew_1 this)))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this TimeIntervalActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getTimeIntervalActionJDialog_0 (JR.lexicalField this 'f_timeIntervalActionScriptConditionJPanel)) t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TimeIntervalActionScriptCondition))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (TimeIntervalActionScriptConditionData.jstatic_TIME) (JR.str (slot-value (JR.lexicalField this 'f_timeHelper) 'f_delay)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TimeIntervalActionScriptCondition) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_toXmlNode_1) this l_document))
        (jm_appendChild_1 l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (TimeIntervalActionScriptConditionData.jstatic_NAME) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TimeIntervalActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Time Interval: " (JR.str (slot-value (JR.lexicalField this 'f_timeHelper) 'f_delay))) this "log"))))

    
(unless (fboundp 'jm_getTimeDelayHelper_0) (cl-defgeneric jm_getTimeDelayHelper_0 (this)))
(cl-defmethod jm_getTimeDelayHelper_0 ((this TimeIntervalActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeHelper)))))

    
(unless (fboundp 'jm_setTimeDelayHelper_1) (cl-defgeneric jm_setTimeDelayHelper_1 (this p1)))
(cl-defmethod jm_setTimeDelayHelper_1 ((this TimeIntervalActionScriptCondition) l_timeHelper)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeHelper) l_timeHelper))))

    
(unless (fboundp 'jm_shouldProcess_1) (cl-defgeneric jm_shouldProcess_1 (this p1)))
(cl-defmethod jm_shouldProcess_1 ((this TimeIntervalActionScriptCondition) l_frame)
  (if (or (and l_frame (with-no-warnings (cl-next-method-p)) (cl-find-class 'Long) (not (JR.instanceOf l_frame 'Long)))) (cl-call-next-method)
  (let (l_timeHelper)
    (cl-block jreturn
        (setf l_timeHelper (jm_getTimeDelayHelper_0 this))
        (if (jm_isTimeTNT_0 l_timeHelper)
            (progn
            (jm_setStartTimeTNT_0 l_timeHelper)
            (cl-return-from jreturn (JR.superCall (quote BasicProfileActionScriptCondition) (function jm_shouldProcess_1) this l_frame))))
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "TimeIntervalActionScriptCondition" "BasicProfileActionScriptCondition")
(JR.inheritStatics "TimeIntervalActionScriptCondition" "TimeIntervalActionScriptConditionInterface")


(JR.classPackage "TimeIntervalActionScriptCondition" "org.allbinary.input.automation.actions.script.condition")

