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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonLocationHelper (JObject)
  ((f_totalColumns :initform 0)
   (f_totalRows :initform 0)
   (f_columnsRemainder :initform 0)
   (f_rowsRemainder :initform 0)
   (f_columnsRemainderHalf :initform 0)
   (f_rowsRemainderHalf :initform 0)))

    
(defun TouchButtonLocationHelper.jnew_0 ()
  (let ((this (make-instance 'TouchButtonLocationHelper)))
    (TouchButtonLocationHelper.jinit_0 this)
    this))

(defun TouchButtonLocationHelper.jinit_0 (this)
    
    
    
    
    
    
  (let (l_buttonSize l_displayInfo)
    (cl-block jreturn
        (setf l_buttonSize (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_totalColumns) (JR.math_round (/ (float (jm_getLastWidth_0 l_displayInfo)) (float l_buttonSize))))
        (setf (JR.lexicalField this 'f_totalRows) (JR.math_round (/ (float (jm_getLastHeight_0 l_displayInfo)) (float l_buttonSize))))
        (setf (JR.lexicalField this 'f_columnsRemainder) (JR.rem (jm_getLastWidth_0 l_displayInfo) l_buttonSize))
        (setf (JR.lexicalField this 'f_columnsRemainderHalf) (ash (JR.lexicalField this 'f_columnsRemainder) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_rowsRemainder) (JR.rem (jm_getLastHeight_0 l_displayInfo) l_buttonSize))
        (setf (JR.lexicalField this 'f_rowsRemainderHalf) (ash (JR.lexicalField this 'f_rowsRemainder) (- (logand 1 31))))))
  this)

    
(unless (fboundp 'jm_getTotalColumns_0) (cl-defgeneric jm_getTotalColumns_0 (this)))
(cl-defmethod jm_getTotalColumns_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalColumns)))))

    
(unless (fboundp 'jm_getTotalRows_0) (cl-defgeneric jm_getTotalRows_0 (this)))
(cl-defmethod jm_getTotalRows_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalRows)))))

    
(unless (fboundp 'jm_getColumnsRemainder_0) (cl-defgeneric jm_getColumnsRemainder_0 (this)))
(cl-defmethod jm_getColumnsRemainder_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columnsRemainder)))))

    
(unless (fboundp 'jm_getRowsRemainder_0) (cl-defgeneric jm_getRowsRemainder_0 (this)))
(cl-defmethod jm_getRowsRemainder_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rowsRemainder)))))

    
(unless (fboundp 'jm_getColumnsRemainderHalf_0) (cl-defgeneric jm_getColumnsRemainderHalf_0 (this)))
(cl-defmethod jm_getColumnsRemainderHalf_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_columnsRemainderHalf)))))

    
(unless (fboundp 'jm_getRowsRemainderHalf_0) (cl-defgeneric jm_getRowsRemainderHalf_0 (this)))
(cl-defmethod jm_getRowsRemainderHalf_0 ((this TouchButtonLocationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rowsRemainderHalf)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TouchButtonLocationHelper))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "totalColumns: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_totalColumns))
        (jm_append_1 l_stringBuffer " totalRows: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_totalRows))
        (jm_append_1 l_stringBuffer " columnsRemainder: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_columnsRemainder))
        (jm_append_1 l_stringBuffer " rowsRemainder: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_rowsRemainder))
        (jm_append_1 l_stringBuffer " columnsRemainderHalf: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_columnsRemainderHalf))
        (jm_append_1 l_stringBuffer " rowsRemainderHalf: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_rowsRemainderHalf))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "TouchButtonLocationHelper" "org.allbinary.input.motion.button")

