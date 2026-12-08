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
;;;; package org.allbinary.logic.visual.dhtml.style.color

(defclass ColorsView (JObject)
  ((f_commonPhoneStrings :initform nil)
   (f_HEXRADIX :initform 0)
   (f_MAX :initform 0)
   (f_delta :initform 0)))

(JR.registerInterfaces (quote ColorsView) (quote (DomNodeInterface )))

    
(defun ColorsView.jnew_0 ()
  (let ((this (make-instance 'ColorsView)))
    (ColorsView.jinit_0 this)
    this))

(defun ColorsView.jinit_0 (this)
    (setf (slot-value this 'f_commonPhoneStrings) (CommonPhoneStrings.jm_getInstance_0))
    (setf (slot-value this 'f_HEXRADIX) 16)
    (setf (slot-value this 'f_MAX) 255)
    (setf (slot-value this 'f_delta) 20)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getColorNode_4) (cl-defgeneric jm_getColorNode_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getColorNode_4 ((this ColorsView) l_document l_redIndex l_greenIndex l_blueIndex)
  (let (l_hexColorStringBuffer l_colorNode)
    (cl-block jreturn
        (setf l_hexColorStringBuffer (StringMaker.jnew_0))
        (if (< l_redIndex (JR.lexicalField this 'f_HEXRADIX))
            (progn
            (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
        (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_redIndex (JR.lexicalField this 'f_HEXRADIX)))
        (if (< l_greenIndex (JR.lexicalField this 'f_HEXRADIX))
            (progn
            (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
        (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_greenIndex (JR.lexicalField this 'f_HEXRADIX)))
        (if (< l_blueIndex (JR.lexicalField this 'f_HEXRADIX))
            (progn
            (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
        (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_blueIndex (JR.lexicalField this 'f_HEXRADIX)))
        (setf l_colorNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ColorData.jm_getInstance_0) 'f_NAME) (jm_toString_0 l_hexColorStringBuffer)))
        (cl-return-from jreturn l_colorNode))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ColorsView) l_document)
  (let (l_node l_blackNode l_hexColorStringBuffer l_colorNode l_index l_whiteNode l_redIndex l_greenIndex l_blueIndex)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ColorsData.jm_getInstance_0) 'f_NAME) "RGB Colors In Hex"))
        (setf l_blackNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ColorData.jm_getInstance_0) 'f_NAME) "000000"))
        (jm_appendChild_1 l_node l_blackNode)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (setf l_hexColorStringBuffer (StringMaker.jnew_0))
            (if (< l_index (JR.lexicalField this 'f_HEXRADIX))
                (progn
                (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
            (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_index (JR.lexicalField this 'f_HEXRADIX)))
            (if (< l_index (JR.lexicalField this 'f_HEXRADIX))
                (progn
                (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
            (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_index (JR.lexicalField this 'f_HEXRADIX)))
            (if (< l_index (JR.lexicalField this 'f_HEXRADIX))
                (progn
                (jm_append_1 l_hexColorStringBuffer (slot-value (JR.lexicalField this 'f_commonPhoneStrings) 'f_ZERO))))
            (jm_append_1 l_hexColorStringBuffer (Integer.jm_toString_2 l_index (JR.lexicalField this 'f_HEXRADIX)))
            (setf l_colorNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ColorData.jm_getInstance_0) 'f_NAME) (jm_toString_0 l_hexColorStringBuffer)))
            (jm_appendChild_1 l_node l_colorNode))
                (setf l_index (JR.i32 (+ l_index (JR.lexicalField this 'f_delta)))))))
        (setf l_whiteNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ColorData.jm_getInstance_0) 'f_NAME) "FFFFFF"))
        (jm_appendChild_1 l_node l_whiteNode)
        (progn
            (setf l_blueIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
            (cl-block jbreak (while (< l_blueIndex (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (progn
                (setf l_greenIndex 0)
                (cl-block jbreak (while (< l_greenIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                    (cl-block jcontinue
                (progn
                    (setf l_redIndex 0)
                    (cl-block jbreak (while (< l_redIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                        (cl-block jcontinue
                    (jm_appendChild_1 l_node (jm_getColorNode_4 this l_document l_redIndex l_greenIndex l_blueIndex)))
                        (setf l_redIndex (JR.i32 (+ l_redIndex (JR.lexicalField this 'f_delta))))))))
                    (setf l_greenIndex (JR.i32 (+ l_greenIndex (JR.lexicalField this 'f_delta))))))))
                (setf l_blueIndex (JR.i32 (+ l_blueIndex (JR.lexicalField this 'f_delta)))))))
        (progn
            (setf l_redIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
            (cl-block jbreak (while (< l_redIndex (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (progn
                (setf l_greenIndex 0)
                (cl-block jbreak (while (< l_greenIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                    (cl-block jcontinue
                (progn
                    (setf l_blueIndex 0)
                    (cl-block jbreak (while (< l_blueIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                        (cl-block jcontinue
                    (jm_appendChild_1 l_node (jm_getColorNode_4 this l_document l_redIndex l_greenIndex l_blueIndex)))
                        (setf l_blueIndex (JR.i32 (+ l_blueIndex (JR.lexicalField this 'f_delta))))))))
                    (setf l_greenIndex (JR.i32 (+ l_greenIndex (JR.lexicalField this 'f_delta))))))))
                (setf l_redIndex (JR.i32 (+ l_redIndex (JR.lexicalField this 'f_delta)))))))
        (progn
            (setf l_greenIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
            (cl-block jbreak (while (< l_greenIndex (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (progn
                (setf l_redIndex 0)
                (cl-block jbreak (while (< l_redIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                    (cl-block jcontinue
                (progn
                    (setf l_blueIndex 0)
                    (cl-block jbreak (while (< l_blueIndex (JR.idiv (JR.lexicalField this 'f_MAX) 2))
                        (cl-block jcontinue
                    (jm_appendChild_1 l_node (jm_getColorNode_4 this l_document l_redIndex l_greenIndex l_blueIndex)))
                        (setf l_blueIndex (JR.i32 (+ l_blueIndex (JR.lexicalField this 'f_delta))))))))
                    (setf l_redIndex (JR.i32 (+ l_redIndex (JR.lexicalField this 'f_delta))))))))
                (setf l_greenIndex (JR.i32 (+ l_greenIndex (JR.lexicalField this 'f_delta)))))))
        (progn
            (setf l_greenIndex 0)
            (cl-block jbreak (while (< l_greenIndex (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (progn
                (setf l_redIndex 0)
                (cl-block jbreak (while (< l_redIndex (JR.lexicalField this 'f_MAX))
                    (cl-block jcontinue
                (progn
                    (setf l_blueIndex 0)
                    (cl-block jbreak (while (< l_blueIndex (JR.lexicalField this 'f_MAX))
                        (cl-block jcontinue
                    (jm_appendChild_1 l_node (jm_getColorNode_4 this l_document l_redIndex l_greenIndex l_blueIndex)))
                        (setf l_blueIndex (JR.i32 (+ l_blueIndex (JR.i32 (* 2 (JR.lexicalField this 'f_delta))))))))))
                    (setf l_redIndex (JR.i32 (+ l_redIndex (JR.i32 (* 2 (JR.lexicalField this 'f_delta))))))))))
                (setf l_greenIndex (JR.i32 (+ l_greenIndex (JR.i32 (* 2 (JR.lexicalField this 'f_delta)))))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "ColorsView" "DomNodeInterface")


(JR.classPackage "ColorsView" "org.allbinary.logic.visual.dhtml.style.color")

