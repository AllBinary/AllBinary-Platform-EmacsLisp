;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.util

;This is a very fast and simple resizable list.
(defclass BasicArrayList (JObject)
  ((f_arrayUtil :initform nil)
   (f_objectArray :initform nil)
   (f_currentIndex :initform 0)))

(defvar BasicArrayList.jcell_SIZE :jnone)
(defun BasicArrayList.jstatic_SIZE ()
  (when (eq BasicArrayList.jcell_SIZE :jnone) (setq BasicArrayList.jcell_SIZE nil) (setq BasicArrayList.jcell_SIZE ", Size: "))
  BasicArrayList.jcell_SIZE)
(defun BasicArrayList.jset_SIZE (value) (setq BasicArrayList.jcell_SIZE value))
(gv-define-simple-setter BasicArrayList.jstatic_SIZE BasicArrayList.jset_SIZE)

    
(defun BasicArrayList.jnew_1 (l_objectArray)
  (let ((this (make-instance 'BasicArrayList)))
    (BasicArrayList.jinit_1 this l_objectArray)
    this))

(defun BasicArrayList.jinit_1 (this l_objectArray)
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_currentIndex) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectArray) l_objectArray)))
  this)

    
(unless (fboundp 'jm_addAt_2) (cl-defgeneric jm_addAt_2 (this p1 p2)))
(cl-defmethod jm_addAt_2 ((this BasicArrayList) l_index l_element)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (or (> l_index (JR.lexicalField this 'f_currentIndex)) (< l_index 0))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL))
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer (BasicArrayList.jstatic_SIZE))
            (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentIndex))
            (JR.throw (JR.newException "IndexOutOfBoundsException" (jm_toString_0 l_stringBuffer)))))
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1)))
        (JR.arraycopy (JR.lexicalField this 'f_objectArray) l_index (JR.lexicalField this 'f_objectArray) (JR.i32 (+ l_index 1)) (JR.i32 (- (JR.lexicalField this 'f_currentIndex) l_index)))
        (setf (aref (JR.lexicalField this 'f_objectArray) l_index) l_element)
        (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BasicArrayList) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1)))
        (setf (aref (JR.lexicalField this 'f_objectArray) (prog1 (JR.lexicalField this 'f_currentIndex) (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1))))) l_anyType)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_removeAt_1) (cl-defgeneric jm_removeAt_1 (this p1)))
(cl-defmethod jm_removeAt_1 ((this BasicArrayList) l_index)
  (let (l_stringBuffer l_oldValue l_numMoved)
    (cl-block jreturn
        (if (>= l_index (JR.lexicalField this 'f_currentIndex))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL))
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer (BasicArrayList.jstatic_SIZE))
            (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentIndex))
            (JR.throw (JR.newException "IndexOutOfBoundsException" (jm_toString_0 l_stringBuffer)))))
        (setf l_oldValue (aref (JR.lexicalField this 'f_objectArray) l_index))
        (setf l_numMoved (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_currentIndex) l_index)) 1)))
        (if (> l_numMoved 0)
            (progn
            (JR.arraycopy (JR.lexicalField this 'f_objectArray) (JR.i32 (+ l_index 1)) (JR.lexicalField this 'f_objectArray) l_index l_numMoved)))
        (setf (aref (JR.lexicalField this 'f_objectArray) (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (- (JR.lexicalField this 'f_currentIndex) 1)))) nil)
        (cl-return-from jreturn l_oldValue))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BasicArrayList) l_anyType)
  (let (l_numMoved l_index)
    (cl-block jreturn
        (if (null l_anyType)
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_currentIndex))
                    (cl-block jcontinue
                (if (null (aref (JR.lexicalField this 'f_objectArray) l_index))
                    (progn
                    (setf l_numMoved (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_currentIndex) l_index)) 1)))
                    (if (> l_numMoved 0)
                        (progn
                        (JR.arraycopy (JR.lexicalField this 'f_objectArray) (JR.i32 (+ l_index 1)) (JR.lexicalField this 'f_objectArray) l_index l_numMoved)))
                    (setf (aref (JR.lexicalField this 'f_objectArray) (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (- (JR.lexicalField this 'f_currentIndex) 1)))) nil)
                    (cl-return-from jreturn t))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_currentIndex))
                    (cl-block jcontinue
                (if (or (eq l_anyType (aref (JR.lexicalField this 'f_objectArray) l_index)) (jm_equals_1 l_anyType (aref (JR.lexicalField this 'f_objectArray) l_index)))
                    (progn
                    (setf l_numMoved (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_currentIndex) l_index)) 1)))
                    (if (> l_numMoved 0)
                        (progn
                        (JR.arraycopy (JR.lexicalField this 'f_objectArray) (JR.i32 (+ l_index 1)) (JR.lexicalField this 'f_objectArray) l_index l_numMoved)))
                    (setf (aref (JR.lexicalField this 'f_objectArray) (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (- (JR.lexicalField this 'f_currentIndex) 1)))) nil)
                    (cl-return-from jreturn t))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_removeAll2_1) (cl-defgeneric jm_removeAll2_1 (this p1)))
(cl-defmethod jm_removeAll2_1 ((this BasicArrayList) l_list)
  (let (l_result l_size l_index)
    (cl-block jreturn
        (setf l_result t)
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (jm_remove_1 this (jm_get_1 l_list l_index))
                (progn
                nil)
                (progn
                (setf l_result nil))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_addAll2_1) (cl-defgeneric jm_addAll2_1 (this p1)))
(cl-defmethod jm_addAll2_1 ((this BasicArrayList) l_list)
  (let (l_listSize l_index)
    (cl-block jreturn
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) (slot-value l_list 'f_currentIndex))))
        (setf l_listSize (slot-value l_list 'f_currentIndex))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_listSize)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_objectArray) (prog1 (JR.lexicalField this 'f_currentIndex) (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) 1))))) (aref (slot-value l_list 'f_objectArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_addAllList_1) (cl-defgeneric jm_addAllList_1 (this p1)))
(cl-defmethod jm_addAllList_1 ((this BasicArrayList) l_list)
  (let (l_newObjectArray)
    (cl-block jreturn
        (setf l_newObjectArray (jm_toArray_0 l_list))
        (cl-return-from jreturn (jm_addAll_1 this l_newObjectArray)))))

    
(unless (fboundp 'jm_addAll_1) (cl-defgeneric jm_addAll_1 (this p1)))
(cl-defmethod jm_addAll_1 ((this BasicArrayList) l_newObjectArray)
  (let (l_numSize)
    (cl-block jreturn
        (setf l_numSize (length l_newObjectArray))
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) l_numSize)))
        (JR.arraycopy l_newObjectArray 0 (JR.lexicalField this 'f_objectArray) (JR.lexicalField this 'f_currentIndex) l_numSize)
        (setf (JR.lexicalField this 'f_currentIndex) (JR.i32 (+ (JR.lexicalField this 'f_currentIndex) l_numSize)))
        (cl-return-from jreturn (/= l_numSize 0)))))

    
(unless (fboundp 'jm_ensureCapacity_1) (cl-defgeneric jm_ensureCapacity_1 (this p1)))
(cl-defmethod jm_ensureCapacity_1 ((this BasicArrayList) l_minSize)
  (let (l_oldCapacity l_newCapacity)
    (cl-block jreturn
        (setf l_oldCapacity (length (JR.lexicalField this 'f_objectArray)))
        (if (> l_minSize l_oldCapacity)
            (progn
            (setf l_newCapacity (JR.i32 (+ (ash (JR.i32 (* l_oldCapacity 3)) (- (logand 1 31))) 1)))
            (if (< l_newCapacity l_minSize)
                (progn
                (setf l_newCapacity l_minSize)))
            (setf (JR.lexicalField this 'f_objectArray) (jm_copyOf_2 (JR.lexicalField this 'f_arrayUtil) (JR.lexicalField this 'f_objectArray) l_newCapacity)))))))

    
(unless (fboundp 'jm_trimToSize_0) (cl-defgeneric jm_trimToSize_0 (this)))
(cl-defmethod jm_trimToSize_0 ((this BasicArrayList))
  (let (l_oldCapacity)
    (cl-block jreturn
        (setf l_oldCapacity (length (JR.lexicalField this 'f_objectArray)))
        (if (< (JR.lexicalField this 'f_currentIndex) l_oldCapacity)
            (progn
            (setf (JR.lexicalField this 'f_objectArray) (jm_copyOf_2 (JR.lexicalField this 'f_arrayUtil) (JR.lexicalField this 'f_objectArray) (JR.lexicalField this 'f_currentIndex))))))))

    
(unless (fboundp 'jm_indexOf_1) (cl-defgeneric jm_indexOf_1 (this p1)))
(cl-defmethod jm_indexOf_1 ((this BasicArrayList) l_anyType)
  (let (l_i)
    (cl-block jreturn
        (if (null l_anyType)
            (progn
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.lexicalField this 'f_currentIndex))
                    (cl-block jcontinue
                (if (null (aref (JR.lexicalField this 'f_objectArray) l_i))
                    (progn
                    (cl-return-from jreturn l_i))))
                    (setf l_i (JR.i32 (+ l_i 1)))))))
            (progn
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.lexicalField this 'f_currentIndex))
                    (cl-block jcontinue
                (if (jm_equals_1 l_anyType (aref (JR.lexicalField this 'f_objectArray) l_i))
                    (progn
                    (cl-return-from jreturn l_i))))
                    (setf l_i (JR.i32 (+ l_i 1))))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_lastIndexOf_1) (cl-defgeneric jm_lastIndexOf_1 (this p1)))
(cl-defmethod jm_lastIndexOf_1 ((this BasicArrayList) l_anyType)
  (let (l_i)
    (cl-block jreturn
        (if (null l_anyType)
            (progn
            (progn
                (setf l_i (JR.i32 (- (JR.lexicalField this 'f_currentIndex) 1)))
                (cl-block jbreak (while (>= l_i 0)
                    (cl-block jcontinue
                (if (null (aref (JR.lexicalField this 'f_objectArray) l_i))
                    (progn
                    (cl-return-from jreturn l_i))))
                    (setf l_i (JR.i32 (- l_i 1)))))))
            (progn
            (progn
                (setf l_i (JR.i32 (- (JR.lexicalField this 'f_currentIndex) 1)))
                (cl-block jbreak (while (>= l_i 0)
                    (cl-block jcontinue
                (if (jm_equals_1 l_anyType (aref (JR.lexicalField this 'f_objectArray) l_i))
                    (progn
                    (cl-return-from jreturn l_i))))
                    (setf l_i (JR.i32 (- l_i 1))))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this BasicArrayList) l_index)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (>= l_index (JR.lexicalField this 'f_currentIndex))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL))
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer (BasicArrayList.jstatic_SIZE))
            (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentIndex))
            (JR.throw (JR.newException "IndexOutOfBoundsException" (jm_toString_0 l_stringBuffer)))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this BasicArrayList) l_index l_element)
  (let (l_stringBuffer l_oldValue)
    (cl-block jreturn
        (if (>= l_index (JR.lexicalField this 'f_currentIndex))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL))
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer (BasicArrayList.jstatic_SIZE))
            (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentIndex))
            (JR.throw (JR.newException "IndexOutOfBoundsException" (jm_toString_0 l_stringBuffer)))))
        (setf l_oldValue (aref (JR.lexicalField this 'f_objectArray) l_index))
        (setf (aref (JR.lexicalField this 'f_objectArray) l_index) l_element)
        (cl-return-from jreturn l_oldValue))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this BasicArrayList))
  (let (l_i)
    (cl-block jreturn
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (JR.lexicalField this 'f_currentIndex))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_objectArray) l_i) nil))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (setf (JR.lexicalField this 'f_currentIndex) 0))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this BasicArrayList))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentIndex)))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this BasicArrayList))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (= (JR.lexicalField this 'f_currentIndex) 0)))))

    
(unless (fboundp 'jm_contains_1) (cl-defgeneric jm_contains_1 (this p1)))
(cl-defmethod jm_contains_1 ((this BasicArrayList) l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (>= (jm_indexOf_1 this l_anyType) 0)))))

    
(unless (fboundp 'jm_toArray_0) (cl-defgeneric jm_toArray_0 (this)))
(cl-defmethod jm_toArray_0 ((this BasicArrayList))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_copyOf_2 (JR.lexicalField this 'f_arrayUtil) (JR.lexicalField this 'f_objectArray) (JR.lexicalField this 'f_currentIndex))))))

    
(unless (fboundp 'jm_toArrayType_1) (cl-defgeneric jm_toArrayType_1 (this p1)))
(cl-defmethod jm_toArrayType_1 ((this BasicArrayList) l_objectArray)
  (let ()
    (cl-block jreturn
        (if (< (length l_objectArray) (JR.lexicalField this 'f_currentIndex))
            (progn
            (cl-return-from jreturn (jm_copyOfType_3 (JR.lexicalField this 'f_arrayUtil) (JR.lexicalField this 'f_objectArray) (JR.lexicalField this 'f_currentIndex) (JR.className l_objectArray)))))
        (JR.arraycopy (JR.lexicalField this 'f_objectArray) 0 l_objectArray 0 (JR.lexicalField this 'f_currentIndex))
        (if (> (length l_objectArray) (JR.lexicalField this 'f_currentIndex))
            (progn
            (setf (aref l_objectArray (JR.lexicalField this 'f_currentIndex)) nil)))
        (cl-return-from jreturn l_objectArray))))

    
(unless (fboundp 'jm_clone_0) (cl-defgeneric jm_clone_0 (this)))
(cl-defmethod jm_clone_0 ((this BasicArrayList))
  (let (l_size l_list l_anyType l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 this))
        (setf l_list (BasicArrayListS.jnew_1 l_size))
        (setf l_anyType nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref (JR.lexicalField this 'f_objectArray) l_index))
            (jm_add_1 l_list l_anyType))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicArrayList))
  (let (l_COMMA_SEP l_stringBuffer l_index)
    (cl-block jreturn
        (setf l_COMMA_SEP (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_currentIndex))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (JR.toString (aref (JR.lexicalField this 'f_objectArray) l_index)))
            (jm_append_1 l_stringBuffer l_COMMA_SEP))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "BasicArrayList" "org.allbinary.util")

