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
;;;; package org.allbinary.logic.visual.dhtml.style.css

(defclass CssElementView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_TITLE :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_value :initform nil)
   (f_title :initform nil)
   (f_description :initform nil)
   (f_cssElementVector :initform nil)
   (f_cssPropertyVector :initform nil)))

(JR.registerInterfaces (quote CssElementView) (quote (DomNodeInterface )))

    
(defun CssElementView.jnew_0 ()
  (let ((this (make-instance 'CssElementView)))
    (CssElementView.jinit_0 this)
    this))

(defun CssElementView.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TITLE) "title")
    (setf (slot-value this 'f_DESCRIPTION) "description")
    
    
    
    
    
  (let (l_stringUtil)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssPropertyVector) (BasicArrayListD.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_title) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_description) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_value) (slot-value l_stringUtil 'f_EMPTY_STRING))))
  this)

    
(defun CssElementView.jnew_1 (l_node)
  (let ((this (make-instance 'CssElementView)))
    (CssElementView.jinit_1 this l_node)
    this))

(defun CssElementView.jinit_1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TITLE) "title")
    (setf (slot-value this 'f_DESCRIPTION) "description")
    
    
    
    
    
  (let (l_valueNode l_titleValueNode l_stringUtil l_descriptionValueNode l_cssElementStyleNodeVector l_nodeList)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_node)))
            (setf (JR.lexicalField this 'f_value) (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
            (setf l_titleValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.lexicalField this 'f_TITLE) (jm_getChildNodes_0 l_node)))
            (if (not (null l_titleValueNode))
                (progn
                (setf (JR.lexicalField this 'f_title) (DomNodeHelper.jm_getTextNodeValue_1 l_titleValueNode)))
                (progn
                (setf l_stringUtil (StringUtil.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_title) (slot-value l_stringUtil 'f_EMPTY_STRING))))
            (setf l_descriptionValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.lexicalField this 'f_DESCRIPTION) (jm_getChildNodes_0 l_node)))
            (if (not (null l_descriptionValueNode))
                (progn
                (setf (JR.lexicalField this 'f_description) (DomNodeHelper.jm_getTextNodeValue_1 l_descriptionValueNode)))
                (progn
                (setf (JR.lexicalField this 'f_description) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Value: ") (JR.lexicalField this 'f_value)) (JR.unescape "\\nTitle: ")) (JR.lexicalField this 'f_title)) (JR.unescape "\\nDescription: ")) (JR.lexicalField this 'f_description))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
            (setf l_cssElementStyleNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (CssElementData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_node)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Child Css Elements: " (JR.str (jm_size_0 l_cssElementStyleNodeVector))) this "CssElementView()")))
            (setf (JR.lexicalField this 'f_cssElementVector) (CssElementsValidationFactory.jm_getInstance_1 l_cssElementStyleNodeVector))
            (setf l_nodeList (jm_getChildNodes_0 l_node))
            (setf (JR.lexicalField this 'f_cssPropertyVector) (CssPropertiesValidationFactory.jm_getInstance_1 l_nodeList))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Value: ") (JR.lexicalField this 'f_value)) (JR.unescape "\\nTitle: ")) (JR.lexicalField this 'f_title)) (JR.unescape "\\nDescription: ")) (JR.lexicalField this 'f_description))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw (JR.newException "Exception" "CssElementView")))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this CssElementView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this CssElementView))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (DomData.jstatic_VALUE) (JR.lexicalField this 'f_value))
        (jm_put_2 l_hashMap (JR.lexicalField this 'f_TITLE) (JR.lexicalField this 'f_title))
        (jm_put_2 l_hashMap (JR.lexicalField this 'f_DESCRIPTION) (JR.lexicalField this 'f_description))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CssElementView) l_document)
  (let (l_hashMap l_node l_size l_cssPropertyDomNodeInterface l_index l_size2 l_cssElementDomNodeInterface)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "CssView HashMap: " (jm_toString_0 l_hashMap)) this "toXmlNode")))
        (setf l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (slot-value (CssElementData.jm_getInstance_0) 'f_NAME) l_hashMap))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_cssPropertyVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_cssPropertyDomNodeInterface (jm_get_1 (JR.lexicalField this 'f_cssPropertyVector) l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_cssPropertyDomNodeInterface l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size2 (jm_size_0 (JR.lexicalField this 'f_cssElementVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_cssElementDomNodeInterface (jm_get_1 (JR.lexicalField this 'f_cssElementVector) l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_cssElementDomNodeInterface l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "CssElementView" "DomNodeInterface")


(JR.classPackage "CssElementView" "org.allbinary.logic.visual.dhtml.style.css")

