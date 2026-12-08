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

(defclass MouseActionScriptInput (BasicProfileActionScriptInput)
  ((f_logUtil :initform nil)
   (f_point :initform nil)
   (f_buttons :initform 0)
   (f_mouseActionScriptInputJPanel :initform nil)))

(JR.registerInterfaces (quote MouseActionScriptInput) (quote (MouseActionScriptInputInterface )))

(defvar MouseActionScriptInput.jcell_NAME :jnone)
(defun MouseActionScriptInput.jstatic_NAME ()
  (when (eq MouseActionScriptInput.jcell_NAME :jnone) (setq MouseActionScriptInput.jcell_NAME nil) (setq MouseActionScriptInput.jcell_NAME "Mouse"))
  MouseActionScriptInput.jcell_NAME)
(defun MouseActionScriptInput.jset_NAME (value) (setq MouseActionScriptInput.jcell_NAME value))
(gv-define-simple-setter MouseActionScriptInput.jstatic_NAME MouseActionScriptInput.jset_NAME)

    
(defun MouseActionScriptInput.jnew_1 (l_node)
  (let ((this (make-instance 'MouseActionScriptInput)))
    (MouseActionScriptInput.jinit_1 this l_node)
    this))

(defun MouseActionScriptInput.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_childNode l_mouseXNode l_mouseXString l_mouseXInteger l_mouseYNode l_mouseYString l_mouseYInteger l_newPoint l_buttons l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptInput" 2 this (MouseActionScriptInput.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_point) (Point.jnew_0))
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (MouseActionScriptInputData.jstatic_BUTTONS)) 0)
                    (progn
                    (setf l_buttons (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setButtonClicks_1 this (jm_intValue_0 l_buttons)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (MouseActionScriptInputData.jstatic_MOVE)) 0)
                    (progn
                    (setf l_mouseXNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_MOVE_X) (jm_getChildNodes_0 l_childNode)))
                    (setf l_mouseXString (DomNodeHelper.jm_getTextNodeValue_1 l_mouseXNode))
                    (setf l_mouseXInteger l_mouseXString)
                    (setf l_mouseYNode (DomSearchHelper.jm_getNode_2 (MouseActionScriptInputData.jstatic_MOVE_Y) (jm_getChildNodes_0 l_childNode)))
                    (setf l_mouseYString (DomNodeHelper.jm_getTextNodeValue_1 l_mouseYNode))
                    (setf l_mouseYInteger l_mouseYString)
                    (setf l_newPoint (Point.jnew_2 (jm_intValue_0 l_mouseXInteger) (jm_intValue_0 l_mouseYInteger)))
                    (jm_setPoint_1 this l_newPoint))
                    (progn
                    (JR.throw (JR.newException "Exception" "Action Script Input Unknown Node"))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Action Script Input Node Null"))))
        (jm_setAllowsChildren_1 this nil)
        (setf (JR.lexicalField this 'f_mouseActionScriptInputJPanel) (MouseActionScriptInputJPanel.jnew_1 this))))
  this)

    
(defun MouseActionScriptInput.jnew_0 ()
  (let ((this (make-instance 'MouseActionScriptInput)))
    (MouseActionScriptInput.jinit_0 this)
    this))

(defun MouseActionScriptInput.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptInput" 1 this (MouseActionScriptInput.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
     nil)
        (setf (JR.lexicalField this 'f_point) (Point.jnew_0))
        (jm_setAllowsChildren_1 this nil)
        (setf (JR.lexicalField this 'f_mouseActionScriptInputJPanel) (MouseActionScriptInputJPanel.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this MouseActionScriptInput) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point))))

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this MouseActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_getButtonClicks_0) (cl-defgeneric jm_getButtonClicks_0 (this)))
(cl-defmethod jm_getButtonClicks_0 ((this MouseActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_buttons)))))

    
(unless (fboundp 'jm_setButtonClicks_1) (cl-defgeneric jm_setButtonClicks_1 (this p1)))
(cl-defmethod jm_setButtonClicks_1 ((this MouseActionScriptInput) l_buttons)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_buttons) l_buttons))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this MouseActionScriptInput))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getMouseActionJDialog_0 (JR.lexicalField this 'f_mouseActionScriptInputJPanel)) t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this MouseActionScriptInput))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (MouseActionScriptInputData.jstatic_BUTTONS) (JR.str (jm_getButtonClicks_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this MouseActionScriptInput) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node l_mouseNode l_hashMap)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptInput) (function jm_toXmlNode_1) this l_document))
        (setf l_mouseNode (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (MouseActionScriptInputData.jstatic_NAME) (jm_toHashMap_0 this)))
        (jm_appendChild_1 l_node l_mouseNode)
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (MouseActionScriptInputData.jstatic_MOVE_X) (JR.str (slot-value (jm_getPoint_0 this) 'f_x)))
        (jm_put_2 l_hashMap (MouseActionScriptInputData.jstatic_MOVE_Y) (JR.str (slot-value (jm_getPoint_0 this) 'f_y)))
        (jm_appendChild_1 l_mouseNode (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (MouseActionScriptInputData.jstatic_MOVE) l_hashMap))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this MouseActionScriptInput) l_frame)
  (let ()
    (cl-block jreturn
        (MouseInputAutomationProcessor.jm_process_1 this))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this MouseActionScriptInput))
  (let (l_buttonStringBuffer l_booleanFactory)
    (cl-block jreturn
        (setf l_buttonStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_buttonStringBuffer "1: ")
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (if (not (eq (logand (jm_getButtonClicks_0 this) (InputEvent.jstatic_BUTTON1_MASK)) 0))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_TRUE_STRING)))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_FALSE_STRING))))
        (jm_append_1 l_buttonStringBuffer " 2: ")
        (if (not (eq (logand (jm_getButtonClicks_0 this) (InputEvent.jstatic_BUTTON2_MASK)) 0))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_TRUE_STRING)))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_FALSE_STRING))))
        (jm_append_1 l_buttonStringBuffer " 3: ")
        (if (not (eq (logand (jm_getButtonClicks_0 this) (InputEvent.jstatic_BUTTON3_MASK)) 0))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_TRUE_STRING)))
            (progn
            (jm_append_1 l_buttonStringBuffer (slot-value l_booleanFactory 'f_FALSE_STRING))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Input Type: " (jm_getName_0 (jm_getInputRobotInterface_0 this))) " Point: ") (JR.str (jm_getPoint_0 this))) " Buttons Clicked: ") (jm_toString_0 l_buttonStringBuffer)) this "log"))))
(JR.inheritStatics "MouseActionScriptInput" "BasicProfileActionScriptInput")
(JR.inheritStatics "MouseActionScriptInput" "MouseActionScriptInputInterface")


(JR.classPackage "MouseActionScriptInput" "org.allbinary.input.automation.actions.script.condition.processors.input")

