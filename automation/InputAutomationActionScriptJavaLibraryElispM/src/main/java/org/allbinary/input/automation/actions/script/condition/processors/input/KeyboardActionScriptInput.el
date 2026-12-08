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

(defclass KeyboardActionScriptInput (BasicProfileActionScriptInput)
  ((f_logUtil :initform nil)
   (f_keyArray :initform nil)
   (f_keyboardActionScriptInputJPanel :initform nil)
   (f_press :initform nil)
   (f_release :initform nil)
   (f_delayBetweenKeys :initform 0)))

(JR.registerInterfaces (quote KeyboardActionScriptInput) (quote (KeyboardActionScriptInputInterface )))

(defvar KeyboardActionScriptInput.jcell_NAME :jnone)
(defun KeyboardActionScriptInput.jstatic_NAME ()
  (when (eq KeyboardActionScriptInput.jcell_NAME :jnone) (setq KeyboardActionScriptInput.jcell_NAME nil) (setq KeyboardActionScriptInput.jcell_NAME "Keyboard"))
  KeyboardActionScriptInput.jcell_NAME)
(defun KeyboardActionScriptInput.jset_NAME (value) (setq KeyboardActionScriptInput.jcell_NAME value))
(gv-define-simple-setter KeyboardActionScriptInput.jstatic_NAME KeyboardActionScriptInput.jset_NAME)

    
(defun KeyboardActionScriptInput.jnew_1 (l_node)
  (let ((this (make-instance 'KeyboardActionScriptInput)))
    (KeyboardActionScriptInput.jinit_1 this l_node)
    this))

(defun KeyboardActionScriptInput.jinit_1 (this l_node)
  (let (l_actionNode l_nodeList l_vector l_childNode l_value l_time l_keyString l_index)
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptInput" 2 this (KeyboardActionScriptInput.jstatic_NAME) l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_keyArray) (vector (KeySingletonFactory.jm_getInstance_1 (KeyEvent.jstatic_VK_0))))
    
    
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (KeyboardActionScriptInputData.jstatic_NAME) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionNode))
            (setf l_vector (BasicArrayListD.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_childNode (jm_item_1 l_nodeList l_index))
                (if (jm_startsWith_1 (jm_getNodeName_0 l_childNode) (KeyboardActionScriptInputData.jstatic_KEY))
                    (progn
                    (setf l_keyString (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_add_1 l_vector l_keyString))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS)) 0)
                    (progn
                    (setf l_time (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setDelayBetweenKeys_1 this (jm_intValue_0 l_time)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (KeyboardActionScriptInputData.jstatic_PRESS)) 0)
                    (progn
                    (setf l_value (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setPress_1 this l_value))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (KeyboardActionScriptInputData.jstatic_RELEASE)) 0)
                    (progn
                    (setf l_value (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                    (jm_setRelease_1 this l_value))
                    (progn
                    (JR.throw (JR.newException "Exception" "Action Script Input Unknown Node"))))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_setKeyArray_1 this (jm_toArrayType_1 l_vector (JR.newArray nil (jm_size_0 l_vector)))))
            (progn
            (JR.throw (JR.newException "Exception" "Action Script Input Node Null"))))
        (jm_setAllowsChildren_1 this nil)
        (if (and (not (jm_isPress_0 this)) (not (jm_isRelease_0 this)))
            (progn
            (jm_setNormal_0 this)))
        (setf (JR.lexicalField this 'f_keyboardActionScriptInputJPanel) (KeyboardActionScriptInputJPanel.jnew_1 this))))
  this)

    
(defun KeyboardActionScriptInput.jnew_0 ()
  (let ((this (make-instance 'KeyboardActionScriptInput)))
    (KeyboardActionScriptInput.jinit_0 this)
    this))

(defun KeyboardActionScriptInput.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptInput" 1 this (KeyboardActionScriptInput.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_keyArray) (vector (KeySingletonFactory.jm_getInstance_1 (KeyEvent.jstatic_VK_0))))
    
    
    
     nil)
        (if (and (not (jm_isPress_0 this)) (not (jm_isRelease_0 this)))
            (progn
            (jm_setNormal_0 this)))
        (jm_setAllowsChildren_1 this nil)
        (jm_setTime_1 this 120)
        (setf (JR.lexicalField this 'f_keyboardActionScriptInputJPanel) (KeyboardActionScriptInputJPanel.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_getDelayBetweenKeys_0) (cl-defgeneric jm_getDelayBetweenKeys_0 (this)))
(cl-defmethod jm_getDelayBetweenKeys_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_delayBetweenKeys)))))

    
(unless (fboundp 'jm_setDelayBetweenKeys_1) (cl-defgeneric jm_setDelayBetweenKeys_1 (this p1)))
(cl-defmethod jm_setDelayBetweenKeys_1 ((this KeyboardActionScriptInput) l_delayBetweenKeys)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_delayBetweenKeys) l_delayBetweenKeys))))

    
(unless (fboundp 'jm_isPress_0) (cl-defgeneric jm_isPress_0 (this)))
(cl-defmethod jm_isPress_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_press)))))

    
(unless (fboundp 'jm_setPress_1) (cl-defgeneric jm_setPress_1 (this p1)))
(cl-defmethod jm_setPress_1 ((this KeyboardActionScriptInput) l_press)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_press) l_press))))

    
(unless (fboundp 'jm_isRelease_0) (cl-defgeneric jm_isRelease_0 (this)))
(cl-defmethod jm_isRelease_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_release)))))

    
(unless (fboundp 'jm_setRelease_1) (cl-defgeneric jm_setRelease_1 (this p1)))
(cl-defmethod jm_setRelease_1 ((this KeyboardActionScriptInput) l_release)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_release) l_release))))

    
(unless (fboundp 'jm_isNormal_0) (cl-defgeneric jm_isNormal_0 (this)))
(cl-defmethod jm_isNormal_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (and (jm_isRelease_0 this) (jm_isPress_0 this))))))

    
(unless (fboundp 'jm_setNormal_0) (cl-defgeneric jm_setNormal_0 (this)))
(cl-defmethod jm_setNormal_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (jm_setPress_1 this t)
        (jm_setRelease_1 this t))))

    
(unless (fboundp 'jm_getKeyArray_0) (cl-defgeneric jm_getKeyArray_0 (this)))
(cl-defmethod jm_getKeyArray_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_keyArray)))))

    
(unless (fboundp 'jm_setKeyArray_1) (cl-defgeneric jm_setKeyArray_1 (this p1)))
(cl-defmethod jm_setKeyArray_1 ((this KeyboardActionScriptInput) l_keyArray)
  (let ()
    (cl-block jreturn
        (if (not (null l_keyArray))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) (JR.str (length l_keyArray))) this "setKeyArray")))
        (setf (JR.lexicalField this 'f_keyArray) l_keyArray))))

    
(unless (fboundp 'jm_showDialog_0) (cl-defgeneric jm_showDialog_0 (this)))
(cl-defmethod jm_showDialog_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getKeyActionJDialog_0 (JR.lexicalField this 'f_keyboardActionScriptInputJPanel)) t))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getText_1 this (jm_getKeyArray_0 this))))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this KeyboardActionScriptInput) l_text)
  (let (l_integerArray)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) l_text) this "setText")
        (setf l_integerArray (jm_integerArrayValue_1 this l_text))
        (jm_setKeyArray_1 this l_integerArray))))

    
(defun KeyboardActionScriptInput.jm_getText_1 (l_integerArray)
  (let (l_index l_stringBuffer l_nextInteger)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (cl-block jbreak (while (< l_index (length l_integerArray))
                (cl-block jcontinue
            (setf l_nextInteger (aref l_integerArray l_index))
            (if (KeyUtil.jm_isNormallyDisplayed_1 l_nextInteger)
                (progn
                (jm_append_1 l_stringBuffer (KeyEvent.jm_getKeyText_1 l_nextInteger)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "&#" (JR.str l_nextInteger)) ";"))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_integerArrayValue_1) (cl-defgeneric jm_integerArrayValue_1 (this p1)))
(cl-defmethod jm_integerArrayValue_1 ((this KeyboardActionScriptInput) l_text)
  (let (l_vector l_index l_aChar l_endIndex l_nextCharString l_integerArray)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) l_text) this "integerArrayValue")
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (length l_text))
                (cl-block jcontinue
            (setf l_aChar (JR.charAt l_text l_index))
            (if (= l_aChar ?\&)
                (progn
                (if (= (JR.charAt l_text (JR.i32 (+ l_index 1))) ?\#)
                    (progn
                    (setf l_endIndex (JR.indexOf l_text ?\; (JR.i32 (+ l_index 1))))
                    (if (/= l_endIndex (JR.i32 (- 1)))
                        (progn
                        (setf l_nextCharString (JR.substring l_text (JR.i32 (+ l_index 2)) l_endIndex))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT) " Char String: ") l_nextCharString) this "integerArrayValue")
                        (jm_add_1 l_vector (JR.substring l_nextCharString l_index (length l_nextCharString)))
                        (setf l_index (JR.i32 (+ (JR.i32 (+ l_index (length l_nextCharString))) 3)))
                        (cl-return-from jcontinue)))))))
            (jm_add_1 l_vector (jm_get_1 (KeySingletonFactory.jm_getHashtable_0) (JR.charString l_aChar)))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_integerArray (jm_toArrayType_1 l_vector (JR.newArray nil (jm_size_0 l_vector))))
        (cl-return-from jreturn l_integerArray))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this KeyboardActionScriptInput))
  (let (l_hashMap l_index)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (jm_getKeyArray_0 this)))
                (cl-block jcontinue
            (jm_put_2 l_hashMap (JR.concat (KeyboardActionScriptInputData.jstatic_KEY) (JR.str l_index)) (JR.str (aref (jm_getKeyArray_0 this) l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_put_2 l_hashMap (KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS) (JR.str (jm_getDelayBetweenKeys_0 this)))
        (jm_put_2 l_hashMap (KeyboardActionScriptInputData.jstatic_PRESS) (JR.boolean (jm_isPress_0 this)))
        (jm_put_2 l_hashMap (KeyboardActionScriptInputData.jstatic_RELEASE) (JR.boolean (jm_isRelease_0 this)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this KeyboardActionScriptInput) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote BasicProfileActionScriptInput) (function jm_toXmlNode_1) this l_document))
        (jm_appendChild_1 l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (KeyboardActionScriptInputData.jstatic_NAME) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this KeyboardActionScriptInput) l_frame)
  (let ()
    (cl-block jreturn
        (KeyboardInputAutomationProcessor.jm_process_1 this))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this KeyboardActionScriptInput))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 this) this "log"))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this KeyboardActionScriptInput))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote BasicProfileActionScriptInput) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer " Text: ")
        (jm_append_1 l_stringBuffer (jm_getText_0 this))
        (jm_append_1 l_stringBuffer " isPress: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isPress_0 this))
        (jm_append_1 l_stringBuffer " isRelease: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isRelease_0 this))
        (jm_append_1 l_stringBuffer " Between Key Delay: ")
        (jm_appendint_1 l_stringBuffer (jm_getDelayBetweenKeys_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "KeyboardActionScriptInput" "BasicProfileActionScriptInput")
(JR.inheritStatics "KeyboardActionScriptInput" "KeyboardActionScriptInputInterface")


(JR.classPackage "KeyboardActionScriptInput" "org.allbinary.input.automation.actions.script.condition.processors.input")

